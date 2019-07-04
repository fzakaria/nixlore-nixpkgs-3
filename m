From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hy: 0.16.0 -> 0.17.0
Date: Thu, 04 Jul 2019 16:06:59 +0000
Message-ID: <64294.r258116084@nixpkgs.nixlore.dev>
In-Reply-To: <64294@nixpkgs.nixlore.dev>
References: <64294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64294#pullrequestreview-258116084
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64294` passes on NixOS
diff LGTM
binary works

```
[33 built, 59 copied (591.4 MiB), 323.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64294
20 package were build:
hy python27Packages.astor python27Packages.baselines python27Packages.dm-sonnet python27Packages.edward python27Packages.graph_nets python27Packages.tensorflow python27Packages.tensorflow-probability python27Packages.tensorflowWithCuda python27Packages.tflearn python37Packages.astor python37Packages.baselines python37Packages.dm-sonnet python37Packages.edward python37Packages.graph_nets python37Packages.rl-coach python37Packages.tensorflow python37Packages.tensorflow-probability python37Packages.tensorflowWithCuda python37Packages.tflearn
```
```
$ ./results/hy/bin/hy
hy 0.17.0 using CPython(default) 2.7.16 on Linux
=>
...
```
```
nix path-info -Sh ./results/hy
/nix/store/03l9cfpyv372r7bbam2drf6mjvr80gfh-hy-0.17.0    103.6M
```
