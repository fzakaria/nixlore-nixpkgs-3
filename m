From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 20:05:27 +0000
Message-ID: <41419.c394187563@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394187563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41419&attempt_id=e7e7a39b-08f8-496a-9b6c-ea80a0e17dc6)

Attempted: python36Packages.jira

Partial log (click to expand)
```
  The script jirashell is installed in '/nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed jira-1.0.15
/private/tmp/nix-build-python3.6-jira-1.0.15.drv-0/jira-1.0.15
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15/lib  /nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15/bin
patching script interpreter paths in /nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15
wrapping `/nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15/bin/jirashell'...
/nix/store/f31zdfjs24irlmmfq7fs7419c052sdf3-python3.6-jira-1.0.15
```
