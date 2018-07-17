From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.1 -> 5.3.2
Date: Tue, 17 Jul 2018 02:48:58 +0000
Message-ID: <43649.c405442629@nixpkgs.nixlore.dev>
In-Reply-To: <43649@nixpkgs.nixlore.dev>
References: <43649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43649#issuecomment-405442629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43649&attempt_id=935203c8-4718-417f-800f-e3d2ac5c8f0b)

Attempted: whois

Partial log (click to expand)
```
install -d /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/share/man/man5/
install -m 0755 whois /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/bin/
install -m 0644 whois.1 /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/share/man/man1/
install -m 0644 whois.conf.5 /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/share/man/man5/
post-installation fixup
gzipping man pages under /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2/bin
patching script interpreter paths in /nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2
/nix/store/jklqafj9nrd4pb2lygiwlnl1q1c2pn2p-whois-5.3.2
```
