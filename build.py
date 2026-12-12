import sqlite3, json, re, sys, pandas as pd
proj,csv,table=sys.argv[1:4]
db=sqlite3.connect(':memory:'); pd.read_csv(f'{proj}/data/{csv}',encoding='utf-8-sig').to_sql(table,db,index=False)
out={}
for name,sql in re.findall(r'-- name: (\w+)\n(.*?);\n?(?=-- name|\Z)',open(f'{proj}/sql/queries.sql').read(),re.S):
    cur=db.execute(sql); cols=[c[0] for c in cur.description]; out[name]=[dict(zip(cols,r)) for r in cur.fetchall()]
json.dump(out,open(f'{proj}/data/results.json','w'),indent=1)
for k,v in out.items(): print(k,[(r.get('label'),r.get('rate'),r.get('n')) if 'rate' in r else r for r in v])
