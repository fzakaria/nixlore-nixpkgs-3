From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=9A=A8_New_commits_are_not_being_built_by_Hydra,_and_?= =?utf-8?q?channels_updates_are_stopped_due_to_a_down_database_server._?= =?utf-8?q?=F0=9F=9A=A8?=
Date: Fri, 20 Dec 2019 22:55:08 +0000
Message-ID: <76106.c568117498@nixpkgs.nixlore.dev>
In-Reply-To: <76106@nixpkgs.nixlore.dev>
References: <76106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76106#issuecomment-568117498
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pg_dumpall` finished:

```
# du --apparent-size -h ./pg_dumpall.sql
109G	./pg_dumpall.sql

# du -h ./pg_dumpall.sql
48G	./pg_dumpall.sql
```

I took a snapshot and will be sending this to my secondary backup machine as soon as the first transfer finishes (likely won't finish before morning, as it is going much further away than Germany to Amsterdam, and also not going to a fancypants Packet datacenter.)

---

We've now requested Hetzner replace the failed disk now. We should be back online once that RAID array recovers. No word yet on the new server we ordered.
