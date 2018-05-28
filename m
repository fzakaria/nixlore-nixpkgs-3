From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 16:19:31 +0000
Message-ID: <41175.c392564667@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392564667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=a112e39c-93d0-4154-b3d8-693052cf17b7)

Attempted: wireshark-cli

The following builds were skipped because they don't evaluate on x86_64-linux: wireshark-gtk

Partial log (click to expand)
```
shrinking /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib/wireshark/plugins/2.4.7/wimaxmacphy.so
shrinking /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib/libwscodecs.so.1.1.0
shrinking /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib/libwireshark.so.10.1.7
shrinking /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib/libwiretap.so.7.0.7
shrinking /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib/libwsutil.so.8.0.0
gzipping man pages under /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/lib  /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7/bin
patching script interpreter paths in /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7
checking for references to /build in /nix/store/4ja3067j8rgp0yc6iw3h4p4iqly9m7nc-wireshark-cli-2.4.7...
```
