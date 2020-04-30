From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 30 Apr 2020 17:19:28 +0000
Message-ID: <84117.r403723258@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#pullrequestreview-403723258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error in externals/dynarmic/src/CMakeLists.txt:
  Imported target "PkgConfig::FMT" includes non-existent path

    "/nix/store/9axh4pacy7l4s7ii9j0ij54nmdslj7yy-fmt-6.2.0-dev//nix/store/9axh4pacy7l4s7ii9j0ij54nmdslj7yy-fmt-6.2.0-dev/include"
```

Having a build error, not sure what's causing the duplicate path.
