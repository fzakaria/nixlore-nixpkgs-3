From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Disable cdvecfill test to fix build on older processors
Date: Sat, 13 Jan 2018 14:06:56 +0000
Message-ID: <33830.r88658187@nixpkgs.nixlore.dev>
In-Reply-To: <33830@nixpkgs.nixlore.dev>
References: <33830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33830#pullrequestreview-88658187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
100% tests passed, 0 tests failed out of 764

Total Test time (real) =  89.91 sec
installing
post-installation fixup
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rlh7v9h8i0v43m4yiyf25ykc0frzs75q-ldcUnittests-1.7.0
building '/nix/store/xaxbgslb0kxrlhi2swm0f6sbdkqhiig9-ldc-1.7.0.drv'...
installing
/nix/store/0rvywwvdwasgyvlgp6npam9yvrvbbaa9-ldc-1.7.0
```
