From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.2 -> 0.24.4
Date: Tue, 31 Jul 2018 09:53:03 +0000
Message-ID: <44258.c409164076@nixpkgs.nixlore.dev>
In-Reply-To: <44258@nixpkgs.nixlore.dev>
References: <44258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44258#issuecomment-409164076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44258&attempt_id=07682d22-2809-4310-8569-ef8574437e55)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
Linking build/release/stable
installing
mkdir -p /nix/store/vcr8s8vm85xn15xwhnlc8g72lxv39861-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/vcr8s8vm85xn15xwhnlc8g72lxv39861-pony-stable-0.1.4/bin
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcr8s8vm85xn15xwhnlc8g72lxv39861-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/vcr8s8vm85xn15xwhnlc8g72lxv39861-pony-stable-0.1.4
/nix/store/9i42yqxvv5nsdzng087ndhpnmpd75sg9-ponyc-0.24.4
/nix/store/vcr8s8vm85xn15xwhnlc8g72lxv39861-pony-stable-0.1.4
```
