From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.5.0 -> 1.6.0
Date: Fri, 02 Mar 2018 03:11:28 +0000
Message-ID: <35936.c369807014@nixpkgs.nixlore.dev>
In-Reply-To: <35936@nixpkgs.nixlore.dev>
References: <35936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35936#issuecomment-369807014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35936&attempt_id=665eeb8b-75cb-45ba-a979-3b2eeed5deea)

Partial log (click to expand)
```
shrinking /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4/libexec/nm-fortisslvpn-auth-dialog
shrinking /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4/libexec/nm-fortisslvpn-service
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4/lib  /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4/libexec
patching script interpreter paths in /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4
checking for references to /build in /nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4...
/nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4
/nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4
/nix/store/idxhw14x0qaxx59zrr4dgclmily5jfn0-openfortivpn-1.6.0
/nix/store/7wrryf3y70akwlgl843clmjmnbiakczs-NetworkManager-fortisslvpn-gnome-1.2.4
```
