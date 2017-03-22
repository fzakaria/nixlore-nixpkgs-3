From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_amarok:_set_MY=5FBASEDIR=5FVERSION_to_avoid_DEF?= =?utf-8?q?AULT=5FMYSQL=5FHOME_/not/a/rea=E2=80=A6?=
Date: Wed, 22 Mar 2017 01:47:48 +0000
Message-ID: <16578.c288273818@nixpkgs.nixlore.dev>
In-Reply-To: <16578@nixpkgs.nixlore.dev>
References: <16578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16578#issuecomment-288273818
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I agree, though it's hard to say for sure since #16588 still blocks using amarok at all for me.  At least, I can say that reverting this commit and running with the debug flags from that issue, I don't see the error reported in #15264, but instead see:

```
amarok:           [CollectionManager] initializing "amarok_collection-mysqlecollection" 
amarok:           [MySqlStorage] Connected to MySQL server 10.1.21-MariaDB-embedded 
amarok:           Connected to MySQL server 10.1.21-MariaDB-embedded 
amarok:           [MySqlStorage] Initialized thread, count== 1 
```

... which looks right.
