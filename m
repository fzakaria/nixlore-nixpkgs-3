From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Imager: init at 1.006
Date: Thu, 29 Nov 2018 15:07:04 +0000
Message-ID: <50620.c442866910@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620#issuecomment-442866910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50620&attempt_id=73c3ad9a-dffa-475e-a68f-9770bf5e46db)

Attempted: perlPackages.Imager

Partial log (click to expand)
```
Installing /nix/store/n775mg8v260j119lf2bprj42n1kbqff6-perl5.28.0-Imager-1.006/share/man/man3/Imager::Tutorial.3
post-installation fixup
Moving /nix/store/n775mg8v260j119lf2bprj42n1kbqff6-perl5.28.0-Imager-1.006/share/man/man3 to /nix/store/28kflg1fdr0smjmhlhy6bzwhjrp89xqk-perl5.28.0-Imager-1.006-devdoc/share/man/man3
Removing empty /nix/store/n775mg8v260j119lf2bprj42n1kbqff6-perl5.28.0-Imager-1.006/share/man/ and (possibly) its parents
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n775mg8v260j119lf2bprj42n1kbqff6-perl5.28.0-Imager-1.006/lib
patching script interpreter paths in /nix/store/n775mg8v260j119lf2bprj42n1kbqff6-perl5.28.0-Imager-1.006
gzipping man pages under /nix/store/28kflg1fdr0smjmhlhy6bzwhjrp89xqk-perl5.28.0-Imager-1.006-devdoc/share/man/
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/28kflg1fdr0smjmhlhy6bzwhjrp89xqk-perl5.28.0-Imager-1.006-devdoc
```
