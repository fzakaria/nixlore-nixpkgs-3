From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.8 -> 1.0
Date: Fri, 09 Aug 2019 01:39:18 +0000
Message-ID: <66353.r272911491@nixpkgs.nixlore.dev>
In-Reply-To: <66353@nixpkgs.nixlore.dev>
References: <66353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66353#pullrequestreview-272911491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` passes on NixOS

However, binary seems to immediately die
```
[nix-shell:~/.cache/nix-review/pr-66353]$ ./results/bazelisk/bin/bazelisk --help
2019/08/08 18:38:19 could not run Bazel: could not start Bazel: fork/exec /home/jon/.cache/bazelisk/bin/bazelbuild/bazel-0.28.1-linux-x86_64: no such file or directory
```
