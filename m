From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql and mariadb are bloated, probably due to static linking
Date: Sat, 03 Oct 2015 09:11:59 +0000
Message-ID: <172.c145230038@nixpkgs.nixlore.dev>
In-Reply-To: <172@nixpkgs.nixlore.dev>
References: <172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172#issuecomment-145230038
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have a bloated mariadb instead (by default) :-) but it's not too bad anymore:

```
36M     /nix/store/07f80n3kjncdnxvmfdysby824519vzgg-mariadb-10.0.21-lib
127M    /nix/store/gs3brddzpcxlsi0fh267rdn5bm9kpbrw-mariadb-10.0.21
```

(EDITed: I didn't give `du` enough time for the files to settle, i.e. likely free reserved extents.)
