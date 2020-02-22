From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql fails to start if dataDir is not default
Date: Sat, 22 Feb 2020 20:48:13 +0000
Message-ID: <80827.c589996698@nixpkgs.nixlore.dev>
In-Reply-To: <80827@nixpkgs.nixlore.dev>
References: <80827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80827#issuecomment-589996698
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The folder is owned by user postgres:
```
[root@compute1:~]# ls -lh /data1
total 8.0K
drwx------ 2      300      300 4.0K Feb 22 08:20 cassandra
drwx------ 2 postgres postgres 4.0K Feb 22 16:04 pgsql
```
