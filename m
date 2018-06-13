From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.3 -> 1.10.4
Date: Wed, 13 Jun 2018 12:57:32 +0000
Message-ID: <41888.c396927578@nixpkgs.nixlore.dev>
In-Reply-To: <41888@nixpkgs.nixlore.dev>
References: <41888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41888#issuecomment-396927578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41888&attempt_id=48bef1d7-76ad-459a-af31-fd077eb7e804)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zjpkiarznsyc6an94gzmwj7ybjl6qnjc-kubernetes-1.10.4/bin
patching script interpreter paths in /nix/store/zjpkiarznsyc6an94gzmwj7ybjl6qnjc-kubernetes-1.10.4
gzipping man pages under /nix/store/a7wdcc66ajbw9w5jaw29ssiw5z572zab-kubernetes-1.10.4-man/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a7wdcc66ajbw9w5jaw29ssiw5z572zab-kubernetes-1.10.4-man
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ipqm7mha4wy9lz57rkwa6d68kjqm5wd-kubernetes-1.10.4-pause/bin
patching script interpreter paths in /nix/store/3ipqm7mha4wy9lz57rkwa6d68kjqm5wd-kubernetes-1.10.4-pause
/nix/store/zjpkiarznsyc6an94gzmwj7ybjl6qnjc-kubernetes-1.10.4
```
