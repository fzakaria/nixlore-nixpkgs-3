From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.1.7 -> 20.2.2
Date: Sat, 16 Dec 2017 15:48:29 +0000
Message-ID: <32722.r83977421@nixpkgs.nixlore.dev>
In-Reply-To: <32722@nixpkgs.nixlore.dev>
References: <32722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32722#pullrequestreview-83977421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
make[6]: Leaving directory '/build/source/lib/runtime_tools/c_src'
make[5]: Leaving directory '/build/source/lib/runtime_tools/c_src'
make[4]: Leaving directory '/build/source/lib/runtime_tools/c_src'
make[4]: Entering directory '/build/source/lib/runtime_tools/doc/src'
make -w RELEASE_PATH="/nix/store/pz5lkgnh027p169jlfc98avpqbfd92vr-erlang-20.2.1/lib/erlang"   release_docs_spec
make[5]: Entering directory '/build/source/lib/runtime_tools/doc/src'
/build/source/make/emd2exml /build/source/HOWTO/DTRACE.md DTRACE.xml
/build/source/make/emd2exml /build/source/HOWTO/SYSTEMTAP.md SYSTEMTAP.xml
building of '/nix/store/qys4yrmfnsxz4d5bryy7v3f4xqlaankj-erlang-20.2.1.drv' timed out after 3600 seconds
error: build of '/nix/store/qys4yrmfnsxz4d5bryy7v3f4xqlaankj-erlang-20.2.1.drv' failed
```
