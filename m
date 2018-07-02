From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] Libsecurity closure reductions
Date: Mon, 02 Jul 2018 22:54:04 +0000
Message-ID: <42887.c401961435@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887#issuecomment-401961435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42887&attempt_id=f9e476a7-72f8-4d6a-847b-2f9424223cca)

Attempted: darwin.security_tool

Partial log (click to expand)
```
Making all for tool security...
make[3]: Nothing to be done for 'internal-tool-compile'.
Making install for tool security...
 Creating /nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115/bin/....
 Installing tool security...
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115/bin
patching script interpreter paths in /nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115
/nix/store/5lg3k82jppyj6f3g9g7kw7fafdcjgn93-SecurityTool-55115
```
