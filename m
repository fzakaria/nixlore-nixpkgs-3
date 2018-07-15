From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.13 -> 2.1.14
Date: Sun, 15 Jul 2018 23:27:35 +0000
Message-ID: <43453.c405126262@nixpkgs.nixlore.dev>
In-Reply-To: <43453@nixpkgs.nixlore.dev>
References: <43453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43453#issuecomment-405126262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43453&attempt_id=c360c1f6-8fc1-4440-86c1-e85ad7f303e8)

Attempted: atom, samba, kodi, neomutt, vlc, afew

Partial log (click to expand)
```
[2730/2945] Linking default/source3/lib/netapi/examples/netlogon/nltest
[2731/2945] Linking default/source3/lib/netapi/examples/join/getjoinableous
[2732/2945] Linking default/source3/libgpo-samba4.so
building of '/nix/store/iiq09xsa5lv3ww89a59vcja3wpkybgm7-samba-4.7.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/y3kicfrzzrlpn02w0j7sa284ashjnvbn-gvfs-1.36.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m18nanvim4190ncpq12iyphiszr1w4h7-kodi-17.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cb38r0wlvnqw2shxxssi21nj3w8w3v3v-vlc-3.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/54zpn9dail750sh7wvmdg3chr3jm8s2n-atom-1.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wfqrmdm58jvrsa2k55rc7lm2r7b4m2kk-kodi-17.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/54zpn9dail750sh7wvmdg3chr3jm8s2n-atom-1.28.1.drv', '/nix/store/cb38r0wlvnqw2shxxssi21nj3w8w3v3v-vlc-3.0.3.drv', '/nix/store/iiq09xsa5lv3ww89a59vcja3wpkybgm7-samba-4.7.6.drv', '/nix/store/wfqrmdm58jvrsa2k55rc7lm2r7b4m2kk-kodi-17.6.drv' failed
```
