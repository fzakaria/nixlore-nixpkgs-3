From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 06:04:11 +0000
Message-ID: <51161.c442330712@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442330712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51161&attempt_id=8de339d5-b7ec-4e8d-a1b7-c96ba210705d)

Attempted: palemoon

Partial log (click to expand)
```
 0:30.15 DEBUG: int main() {
 0:30.15 DEBUG: pthread_create()
 0:30.15 DEBUG: ; return 0; }
 0:30.15 DEBUG: configure: error:  --with-pthreads specified for a system without pthread support
 0:30.15 ERROR: old-configure failed
 0:30.23 *** Fix above errors and then restart with\
 0:30.23                "/nix/store/2rnw4pxq934hf0yazdrszs91rf7v7kjg-gnumake-4.2.1/bin/make -f client.mk build"
 0:30.23 make: *** [client.mk:378: configure] Error 1
builder for '/nix/store/4v5alpcbcy73zqfk62ah3hlhgr8ka6lw-palemoon-28.2.1.drv' failed with exit code 2
error: build of '/nix/store/4v5alpcbcy73zqfk62ah3hlhgr8ka6lw-palemoon-28.2.1.drv' failed
```
