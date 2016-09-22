From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 20150326.981b7bc1 -> 0.3.1
Date: Thu, 22 Sep 2016 09:27:55 +0000
Message-ID: <18809.c248853158@nixpkgs.nixlore.dev>
In-Reply-To: <18809@nixpkgs.nixlore.dev>
References: <18809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18809#issuecomment-248853158
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed building on hydra: http://hydra.nixos.org/build/40928514 but it def. builds:

```
$ (~/src/nixpkgs):git:* bazel-update
$ /nix/store/bc521c0r59gmqynf4bwrzr4k9yx7ykhd-bazel-0.3.1/bin/bazel version
Build label: 0.3.1- (@non-git)
Build target: bazel-out/local-fastbuild/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Wed Sep 21 17:35:41 2016 (1474479341)
Build timestamp: 1474479341
Build timestamp as int: 1474479341
```

Not sure what's going on and how to debug hydra.
