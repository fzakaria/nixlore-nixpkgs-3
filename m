From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.2 -> 5.4.0
Date: Fri, 26 Oct 2018 18:49:36 +0000
Message-ID: <49176.c433508052@nixpkgs.nixlore.dev>
In-Reply-To: <49176@nixpkgs.nixlore.dev>
References: <49176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49176#issuecomment-433508052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49176&attempt_id=e9128609-5647-453c-b390-5f59ad5348ab)

Attempted: whois

Partial log (click to expand)
```
install -d /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/share/man/man5/
install -m 0755 whois /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/bin/
install -m 0644 whois.1 /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/share/man/man1/
install -m 0644 whois.conf.5 /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/share/man/man5/
post-installation fixup
gzipping man pages under /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0/bin
patching script interpreter paths in /nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0
/nix/store/w5rfskskhmbr5cdjkldfq3rcp85f3s14-whois-5.4.0
```
