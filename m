From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: package coreclr (from git)
Date: Wed, 24 Jun 2015 13:25:07 +0000
Message-ID: <8485.c114866635@nixpkgs.nixlore.dev>
In-Reply-To: <8485@nixpkgs.nixlore.dev>
References: <8485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8485#issuecomment-114866635
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build:

```
Invoking cmake with arguments: "/tmp/nix-build-coreclr-git-8c70800b5e.drv-0/coreclr-8c70800b5e8dc5535c379dec4a6fb32f7ab5e878-src" DEBUG
./build.sh: /tmp/nix-build-coreclr-git-8c70800b5e.drv-0/coreclr-8c70800b5e8dc5535c379dec4a6fb32f7ab5e878-src/src/pal/tools/gen-buildsys-clang.sh: /usr/bin/env: bad interpreter: No such file or directory
Failed to generate native component build project!
builder for ‘/nix/store/yc6khiy7xq6n1as2xb2z3n3gv78n9vyh-coreclr-git-8c70800b5e.drv’ failed with exit code 1
```

You are not using chroot builds?
