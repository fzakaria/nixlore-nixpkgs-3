From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: port to qt5
Date: Fri, 11 May 2018 17:55:09 +0000
Message-ID: <40371.c388438390@nixpkgs.nixlore.dev>
In-Reply-To: <40371@nixpkgs.nixlore.dev>
References: <40371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40371#issuecomment-388438390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40371&attempt_id=7f3ef1e4-9577-432d-8018-cc285bc735ca)

Attempted: git-cola

Partial log (click to expand)
```
[5828/17529] CC obj/third_party/ffmpeg/ffmpeg_internal/buffer.o
[5829/17529] CXX obj/third_party/pdfium/fxge/cfx_gemodule.o
[5830/17529] CC obj/third_party/ffmpeg/ffmpeg_internal/aac_parser.o
[5831/17529] CXX obj/third_party/pdfium/fxge/cttfontdesc.o
[5832/17529] CXX obj/services/service_manager/public/interfaces/interfaces_blink/service.mojom-blink.o
[5833/17529] CC obj/third_party/ffmpeg/ffmpeg_internal/mux.o
building of '/nix/store/j8zfhsjxn7vkm8lzps9202wa0skjnygx-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gaqsi99f9grnn17860b8c9fip9543hym-python2.7-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wn9d7l6ciya7dk0094a7ph5jyxr43a0j-git-cola-3.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wn9d7l6ciya7dk0094a7ph5jyxr43a0j-git-cola-3.1.drv' failed
```
