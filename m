From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pulseaudio: build with meson
Date: Sun, 08 Sep 2019 18:10:07 +0000
Message-ID: <68313.c529228149@nixpkgs.nixlore.dev>
In-Reply-To: <68313@nixpkgs.nixlore.dev>
References: <68313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68313#issuecomment-529228149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes for the frameworks. For the `enable_mac_universal`, that probably refers to https://en.wikipedia.org/wiki/Universal_binary, I am not sure if that is still needed these days.

**Edit:** quoting from the WP entry:

> Starting with Mac OS X Snow Leopard, only Intel-based Macs are supported, so software that specifically depends upon capabilities present only in Mac OS X 10.6 or newer will only run on Intel-based Macs and therefore does not require Intel/PPC fat binaries. Additionally, starting with OS X Lion, only 64-bit Intel Macs are supported, so software that specifically depends on new features in OS X 10.7 or newer will only run on 64-bit processors and therefore does not require 32-bit/64-bit fat binaries.[3][4] Presently, fat binaries would only be necessary for software that is designed to have backward compatibility with older versions of Mac OS X running on older hardware.
