From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.38 -> 1.12.39; goffice: 0.10.38 -> 0.10.39
Date: Tue, 20 Mar 2018 08:39:03 +0000
Message-ID: <37420.c374516334@nixpkgs.nixlore.dev>
In-Reply-To: <37420@nixpkgs.nixlore.dev>
References: <37420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37420#issuecomment-374516334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37420&attempt_id=72e2993f-b896-4803-a0e0-aaee0ac16d3f)

Attempted: gnumeric

Partial log (click to expand)
```
shrinking /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib/gnumeric/1.12.39/plugins/excelplugins/plugin.so
shrinking /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib/gnumeric/1.12.39/plugins/excelplugins/xlcall32.so
shrinking /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib/gnumeric/1.12.39/plugins/plan_perfect/plan_perfect.so
shrinking /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib/libspreadsheet-1.12.39.so
gzipping man pages under /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib  /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/bin 
patching script interpreter paths in /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39
/nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39/lib/gnumeric/1.12.39/plugins/perl-func/perl_func.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-gnumeric-1.12.39.drv-0 in /nix/store/nmjqyd3f13f7x6cld9dl7bl745anf3sh-gnumeric-1.12.39...
```
