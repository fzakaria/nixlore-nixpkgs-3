From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.28 -> 2.29
Date: Tue, 29 May 2018 23:51:40 +0000
Message-ID: <41233.c392985008@nixpkgs.nixlore.dev>
In-Reply-To: <41233@nixpkgs.nixlore.dev>
References: <41233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41233#issuecomment-392985008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41233&attempt_id=333d3348-0d61-4675-a9b5-fae6a6e2da1a)

Attempted: thttpd

Partial log (click to expand)
```
shrinking /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/www/cgi-bin/redirect
shrinking /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/www/cgi-bin/ssi
shrinking /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/www/cgi-bin/phf
gzipping man pages under /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/sbin
patching script interpreter paths in /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29
/nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/sbin/syslogtocern: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29...
moving /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/sbin/* to /nix/store/hbab4sxrd03rn29fr2hzxcqhdb11ac7r-thttpd-2.29/bin
```
