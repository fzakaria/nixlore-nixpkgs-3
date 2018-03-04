From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.7.9 -> 1.8.4
Date: Sun, 04 Mar 2018 21:03:29 +0000
Message-ID: <36310.c370263811@nixpkgs.nixlore.dev>
In-Reply-To: <36310@nixpkgs.nixlore.dev>
References: <36310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36310#issuecomment-370263811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36310&attempt_id=03b2e0d7-c676-4afe-b433-2f6fad022f8d)

Partial log (click to expand)
```
	install -m 644 doc/$x.txt "/nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/doc to /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/share/doc
gzipping man pages under /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/sbin
patching script interpreter paths in /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4
moving /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/sbin/* to /nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4/bin
/nix/store/j6f9yzp66s0zmhqnhbids5l79n65adwk-haproxy-1.8.4
```
