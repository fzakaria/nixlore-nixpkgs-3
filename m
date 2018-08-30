From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: 4.1.3 -> 4.1.4
Date: Thu, 30 Aug 2018 20:06:28 +0000
Message-ID: <45805.c417450189@nixpkgs.nixlore.dev>
In-Reply-To: <45805@nixpkgs.nixlore.dev>
References: <45805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45805#issuecomment-417450189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45805&attempt_id=c9b4146d-afad-41be-8963-793124bd7daa)

Attempted: powerdns

Partial log (click to expand)
```
shrinking /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/bin/zone2json
shrinking /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/bin/saxfr
shrinking /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/bin/dnsscope
shrinking /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/sbin/pdns_server
gzipping man pages under /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/lib  /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/bin  /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/sbin
patching script interpreter paths in /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4
checking for references to /build in /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4...
moving /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/sbin/* to /nix/store/dlz73xb7953m1l7k87wzqd7krpsvwmja-powerdns-4.1.4/bin
```
