From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Fri, 07 Jul 2017 18:54:16 +0000
Message-ID: <27093.c313764629@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313764629
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>tracked connection can be also listed with conntrack -L from conntrack_tools.
```
[root@nixos:~]# conntrack -L
conntrack v1.4.4 (conntrack-tools): 0 flow entries have been shown.

[root@nixos:~]# conntrack -S
cpu=0     found=0 invalid=22 ignore=0 insert=0 insert_failed=0 drop=0 early_drop=0 error=0 search_restart=0
```
