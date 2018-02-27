From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 2.3.0 -> 2.4.1
Date: Tue, 27 Feb 2018 06:28:10 +0000
Message-ID: <35815.c368761621@nixpkgs.nixlore.dev>
In-Reply-To: <35815@nixpkgs.nixlore.dev>
References: <35815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35815#issuecomment-368761621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35815&attempt_id=5e63bf71-6719-4bf1-80b7-424bd26d322d)

Partial log (click to expand)
```
shrinking /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/share/libwebsockets-test-server/plugins/libprotocol_lws_ssh_base.so
shrinking /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/share/libwebsockets-test-server/plugins/libprotocol_lws_sshd_demo.so
shrinking /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/share/libwebsockets-test-server/plugins/libprotocol_lws_table_dirlisting.so
shrinking /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/share/libwebsockets-test-server/plugins/libprotocol_dumb_increment.so
shrinking /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/lib/libwebsockets.so.12
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/lib  /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1/bin 
patching script interpreter paths in /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1
checking for references to /tmp/nix-build-libwebsockets-2.4.1.drv-0 in /nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1...
/nix/store/lm20nl7bdr3fmnagp48b4a7pjagv5qdf-libwebsockets-2.4.1
```
