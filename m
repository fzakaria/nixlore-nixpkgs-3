From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.12 -> 0.9.13
Date: Thu, 08 Nov 2018 22:27:33 +0000
Message-ID: <49944.c437178996@nixpkgs.nixlore.dev>
In-Reply-To: <49944@nixpkgs.nixlore.dev>
References: <49944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49944#issuecomment-437178996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49944&attempt_id=2a269e95-a08a-425d-8722-d5e08f25f9c0)

Attempted: rapid-photo-downloader

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6r4clzqra5n5am0xsi2fmi7w9i85p68r-qtwebkit-5.212-alpha-01-26-2018-dev/lib
patching script interpreter paths in /nix/store/6r4clzqra5n5am0xsi2fmi7w9i85p68r-qtwebkit-5.212-alpha-01-26-2018-dev
checking for references to /build in /nix/store/6r4clzqra5n5am0xsi2fmi7w9i85p68r-qtwebkit-5.212-alpha-01-26-2018-dev...
postPatchMkspecs
Moving /nix/store/d4djagj6pwfh02rnhl7m7cnr4sfhyx9c-qtwebkit-5.212-alpha-01-26-2018/mkspecs to /nix/store/6r4clzqra5n5am0xsi2fmi7w9i85p68r-qtwebkit-5.212-alpha-01-26-2018-dev/mkspecs
rmdir: failed to remove '/nix/store/d4djagj6pwfh02rnhl7m7cnr4sfhyx9c-qtwebkit-5.212-alpha-01-26-2018': Directory not empty
postPatchMkspecs
cannot build derivation '/nix/store/19hlsmbn7qjnalal8fmnncl1vkc0194q-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nznv19qj7c8hrfhn1q72hvv7cip53zxg-rapid-photo-downloader-0.9.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nznv19qj7c8hrfhn1q72hvv7cip53zxg-rapid-photo-downloader-0.9.13.drv' failed
```
