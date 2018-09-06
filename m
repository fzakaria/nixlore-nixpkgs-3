From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genanki: init at 0.6.0
Date: Thu, 06 Sep 2018 17:59:04 +0000
Message-ID: <46140.c419186639@nixpkgs.nixlore.dev>
In-Reply-To: <46140@nixpkgs.nixlore.dev>
References: <46140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46140#issuecomment-419186639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46140&attempt_id=41e3598b-d0f4-4e31-b08c-8d3c001180c3)

Attempted: python3.pkgs.genanki

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.genanki

Partial log (click to expand)
```
Requirement already satisfied: frozendict in /nix/store/p6sn79zrr4jckh8izbvbq4d7wl3ggk9q-python3.6-frozendict-1.2/lib/python3.6/site-packages (from genanki==0.6.0) (1.2)
Requirement already satisfied: cached-property in /nix/store/6i1smwrlm1082fdsr5wgyvirdzlzcp8w-python3.6-cached-property-1.4.2/lib/python3.6/site-packages (from genanki==0.6.0) (1.4.2)
Installing collected packages: genanki
Successfully installed genanki-0.6.0
/private/tmp/nix-build-python3.6-genanki-0.6.0.drv-0/genanki-0.6.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y776xwk6sbaw78a7xys5cxp5pd60sdlg-python3.6-genanki-0.6.0/lib
patching script interpreter paths in /nix/store/y776xwk6sbaw78a7xys5cxp5pd60sdlg-python3.6-genanki-0.6.0
/nix/store/y776xwk6sbaw78a7xys5cxp5pd60sdlg-python3.6-genanki-0.6.0
```
