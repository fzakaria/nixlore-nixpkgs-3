From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 16:24:27 +0000
Message-ID: <5371.c67348082@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67348082
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I might not getting something terribly obvious here, but I don't see the link between

"openvpn: relocation error: /nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20/lib/libpthread.so.0: symbol __libc_vfork, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference"

and a potentially wrong version of libsystemd-daemon.so.0 due to pollution of LD_LIBRARY_PATH. Could someone please elaborate for me?
