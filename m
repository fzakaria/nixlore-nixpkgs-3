From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 19:29:42 +0000
Message-ID: <51161.c442574235@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442574235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51161&attempt_id=a6247d6d-0bea-4997-9dac-2dd74d369f61)

Attempted: palemoon

Partial log (click to expand)
```
 0:19.14 DEBUG: int main() {
 0:19.14 DEBUG: pthread_create()
 0:19.14 DEBUG: ; return 0; }
 0:19.14 DEBUG: configure: error:  --with-pthreads specified for a system without pthread support
 0:19.14 ERROR: old-configure failed
 0:19.19 *** Fix above errors and then restart with\
 0:19.19                "/nix/store/2rnw4pxq934hf0yazdrszs91rf7v7kjg-gnumake-4.2.1/bin/make -f client.mk build"
 0:19.19 make: *** [client.mk:378: configure] Error 1
builder for '/nix/store/75zdw7amparpj4k42zlb61ym4jqi5ydi-palemoon-28.2.1.drv' failed with exit code 2
error: build of '/nix/store/75zdw7amparpj4k42zlb61ym4jqi5ydi-palemoon-28.2.1.drv' failed
```
