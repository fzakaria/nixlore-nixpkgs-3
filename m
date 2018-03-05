From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcloudproviders: init at 0.2.5
Date: Mon, 05 Mar 2018 03:24:31 +0000
Message-ID: <36322.c370299587@nixpkgs.nixlore.dev>
In-Reply-To: <36322@nixpkgs.nixlore.dev>
References: <36322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36322#issuecomment-370299587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36322&attempt_id=87b87d9f-e033-45cf-b959-4566dd2a7add)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5s47kfbdbi08jhg88k43vz5z54vmilzm-libcloudproviders-0.2.5-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5s47kfbdbi08jhg88k43vz5z54vmilzm-libcloudproviders-0.2.5-dev/lib 
patching script interpreter paths in /nix/store/5s47kfbdbi08jhg88k43vz5z54vmilzm-libcloudproviders-0.2.5-dev
checking for references to /tmp/nix-build-libcloudproviders-0.2.5.drv-0 in /nix/store/5s47kfbdbi08jhg88k43vz5z54vmilzm-libcloudproviders-0.2.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zxviqlbqg4fmiaic1bqqwv73ral7xgdx-libcloudproviders-0.2.5-devdoc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zxviqlbqg4fmiaic1bqqwv73ral7xgdx-libcloudproviders-0.2.5-devdoc
checking for references to /tmp/nix-build-libcloudproviders-0.2.5.drv-0 in /nix/store/zxviqlbqg4fmiaic1bqqwv73ral7xgdx-libcloudproviders-0.2.5-devdoc...
/nix/store/k75kpcdzp4f7kkhr2fl7pz1gvdg5a6sb-libcloudproviders-0.2.5
```
