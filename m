From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-editor: 5.5 -> 5.6
Date: Sun, 18 Feb 2018 23:22:30 +0000
Message-ID: <35152.c366557753@nixpkgs.nixlore.dev>
In-Reply-To: <35152@nixpkgs.nixlore.dev>
References: <35152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35152#issuecomment-366557753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35152&attempt_id=40a7bf0a-8e6a-445c-be34-61380b37aa76)

Partial log (click to expand)
```
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/bin 
patching script interpreter paths in /nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/share/leo-editor/leo/extensions/hooks/pre-commit: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/share/leo-editor/leo/extensions/hooks/commit-msg: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/share/leo-editor/leo/scripts/leo: interpreter directive changed from "/usr/bin/env python" to "/nix/store/cx70h4azq5fk5lm6n6rlsamvd2v9k2s1-python3-3.6.4/bin/python"
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/share/leo-editor/leo/external/saveleo: interpreter directive changed from "/usr/bin/python" to "/nix/store/cx70h4azq5fk5lm6n6rlsamvd2v9k2s1-python3-3.6.4/bin/python"
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6/share/leo-editor/launchLeo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/cx70h4azq5fk5lm6n6rlsamvd2v9k2s1-python3-3.6.4/bin/python"
checking for references to /tmp/nix-build-leo-editor-5.6.drv-0 in /nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6...
/nix/store/b48gnkrskw7zm3w1bbacsnad5003p1pf-leo-editor-5.6
```
