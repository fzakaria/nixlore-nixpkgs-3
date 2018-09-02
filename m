From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.50
Date: Sun, 02 Sep 2018 13:15:32 +0000
Message-ID: <45901.c417930151@nixpkgs.nixlore.dev>
In-Reply-To: <45901@nixpkgs.nixlore.dev>
References: <45901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45901#issuecomment-417930151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45901&attempt_id=ab3588ca-dfd5-4342-903b-6c861412edc0)

Attempted: networkmanager, blueman, bluez-tools, obexd, obexftp, bluedevil

The following builds were skipped because they don't evaluate on x86_64-linux: obex-data-server

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0d6d2l4avfc98yy223wskh5kla9fs00r-network-manager-1.10.2-dev/lib
patching script interpreter paths in /nix/store/0d6d2l4avfc98yy223wskh5kla9fs00r-network-manager-1.10.2-dev
checking for references to /build in /nix/store/0d6d2l4avfc98yy223wskh5kla9fs00r-network-manager-1.10.2-dev...
/nix/store/546l7faksa5lhv9gq6k0biigdgm6ykpi-network-manager-1.10.2
/nix/store/xzvvp8x8wsbd59hhas6l4bq0k0mdipfx-blueman-2.0.5
/nix/store/7ridcd1x6r4cmzrn6prva2wcdjz35sik-bluez-tools-2016-12-12
/nix/store/xi86vjr8j63ibj5brvbnfgj5vabj3vyr-obexd-0.48
/nix/store/vd8xwv4i4djwqzrqf92w5fxk9m20m0w6-obexftp-0.24
/nix/store/j3sxa5di8llrnrmkagpr4zz9zhrs80iq-bluedevil-5.12.6
```
