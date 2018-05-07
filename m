From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 07 May 2018 09:04:12 +0000
Message-ID: <39482.c387004669@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-387004669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39482&attempt_id=966978b0-d360-4ee9-958f-5aa6af9178c4)

Attempted: meguca

Partial log (click to expand)
```
INFO:root: - ok
make[1]: Leaving directory '/private/tmp/nix-build-meguca-unstable-2018-05-05.drv-0/meguca-4c23a96/client_cpp'
rm -f www/wasm/main.*
cp client_cpp/*.wasm client_cpp/*.js www/wasm
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc1dj8a76gh02q7r81ns8h7zggh91wfs-meguca-unstable-2018-05-05/bin
patching script interpreter paths in /nix/store/wc1dj8a76gh02q7r81ns8h7zggh91wfs-meguca-unstable-2018-05-05
/nix/store/wc1dj8a76gh02q7r81ns8h7zggh91wfs-meguca-unstable-2018-05-05
```
