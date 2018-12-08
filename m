From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: Access to file is not permitted
Date: Sat, 08 Dec 2018 21:53:58 +0000
Message-ID: <51309.c445492736@nixpkgs.nixlore.dev>
In-Reply-To: <51309@nixpkgs.nixlore.dev>
References: <51309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51309#issuecomment-445492736
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same problem. I've had netdata installed for a while and now I'm getting

```Access to file is not permitted: /nix/store/lj1ifxwl3cw8xg9l9a3cgmxip59im26a-netdata-1.11.0/share/netdata/web//index.html```

Stat gives me
```
  File: /nix/store/lj1ifxwl3cw8xg9l9a3cgmxip59im26a-netdata-1.11.0/share/netdata/web//index.html
  Size: 328676    	Blocks: 648        IO Block: 4096   regular file
Device: 1ah/26d	Inode: 78177322    Links: 1
Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2018-11-19 04:42:08.000000000 +0000
Modify: 1970-01-01 00:00:01.000000000 +0000
Change: 2018-11-19 04:42:08.381484497 +0000
 Birth: -
```
