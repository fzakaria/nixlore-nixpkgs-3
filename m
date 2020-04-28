From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libusb_=E2=86=92_libusb-compat-0=5F1,_libusb1_?= =?utf-8?q?=E2=87=A0_libusb?=
Date: Tue, 28 Apr 2020 12:23:21 +0000
Message-ID: <86165.rc416568192@nixpkgs.nixlore.dev>
In-Reply-To: <86165.rc416557249@nixpkgs.nixlore.dev>
References: <86165@nixpkgs.nixlore.dev> <86165.rc416557249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86165#discussion_r416568192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero/default.nix b/pkgs/applications/blockchains/monero/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      boost miniupnpc openssl unbound
>      cppzmq zeromq pcsclite readline
>      libsodium hidapi randomx rapidjson
> -    pythonProtobuf libusb

Then it must be broken on master.
