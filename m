From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multibootusb: init at 9.2.0
Date: Tue, 15 May 2018 16:56:50 +0000
Message-ID: <40184.c389238724@nixpkgs.nixlore.dev>
In-Reply-To: <40184@nixpkgs.nixlore.dev>
References: <40184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40184#issuecomment-389238724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40184&attempt_id=df9c8d26-e56a-4d16-bac0-869d2b5028a2)

Attempted: multibootusb

Partial log (click to expand)
```
[4976/17529] CC obj/third_party/libvpx/bundled_libvpx/bitstream.o
[4977/17529] CC obj/third_party/libvpx/bundled_libvpx/picklpf.o
[4978/17529] CC obj/third_party/libvpx/bundled_libvpx/segmentation.o
[4979/17529] CC obj/third_party/libvpx/bundled_libvpx/encodemv.o
[4980/17529] CXX obj/third_party/libjingle_xmpp/rtc_task_runner/task.o
building of '/nix/store/8nj7ymifklw7cdrjs99s93l4df59aihs-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mbxr6gli572pdfkanj6rhlndvw0xh6wm-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sds6nyp4m89f413d8g6cx19grc71h80s-qt-full-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z0g822b5v7l775gx7m20dnzydzxqf3pp-multibootusb-9.2.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z0g822b5v7l775gx7m20dnzydzxqf3pp-multibootusb-9.2.0.drv' failed
```
