From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 3.1.2 -> 3.1.6
Date: Tue, 20 Mar 2018 09:35:55 +0000
Message-ID: <37419.c374532218@nixpkgs.nixlore.dev>
In-Reply-To: <37419@nixpkgs.nixlore.dev>
References: <37419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37419#issuecomment-374532218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37419&attempt_id=17bb6f75-0e5c-45e2-8137-b0deb5acbefc)

Attempted: electron-cash

Partial log (click to expand)
```
[1441/17378] CXX obj/components/discardable_memory/service/service/discardable_shared_memory_manager.o
[1442/17378] CXX obj/ipc/ipc/ipc_channel_proxy.o
[1443/17378] CXX obj/media/midi/midi/midi_message_queue.o
[1444/17378] CXX obj/ipc/ipc/ipc_message_attachment_set.o
[1445/17378] CXX obj/device/serial/serial_mojo_shared_cpp_sources/serial.mojom-shared.o
[1446/17378] CXX obj/ipc/ipc/ipc_mojo_param_traits.o
building of '/nix/store/irmwj8p8xq4j11jwqjw0xvsdgv6hxhwp-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zj2h89iwzl5ic1jzwy2qpgflz6902q7b-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0k6xwyq1swjaipl1ghgrg3f4v5hd6df4-electron-cash-3.1.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0k6xwyq1swjaipl1ghgrg3f4v5hd6df4-electron-cash-3.1.6.drv' failed
```
