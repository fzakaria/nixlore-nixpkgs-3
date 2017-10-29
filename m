From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-scrypt: init at 1.2
Date: Sun, 29 Oct 2017 21:54:45 +0000
Message-ID: <30930.r72711768@nixpkgs.nixlore.dev>
In-Reply-To: <30930@nixpkgs.nixlore.dev>
References: <30930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30930#pullrequestreview-72711768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system: x86_64-darwin

```
  "_lua_pushboolean", referenced from:
      _luascrypt_verify_password in luascrypt-cea921.o
  "_lua_pushstring", referenced from:
      _luascrypt_hash_password in luascrypt-cea921.o
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:52: scrypt-5.2.so] Error 1
builder for '/nix/store/42h48vpi4wyif5s0d04fq337h4yaz033-lua5.2-lua-scrypt-1.2.drv' failed with exit code 2
error: build of '/nix/store/42h48vpi4wyif5s0d04fq337h4yaz033-lua5.2-lua-scrypt-1.2.drv' on 'ssh://mac1' failed: builder for '/nix/store/42h48vpi4wyif5s0d04fq337h4yaz033-lua5.2-lua-scrypt-1.2.drv' failed with exit code 2
error: build of '/nix/store/42h48vpi4wyif5s0d04fq337h4yaz033-lua5.2-lua-scrypt-1.2.drv' failed
```
