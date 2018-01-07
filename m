From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbladeRF: 1.4.0 -> 1.9.0
Date: Sun, 07 Jan 2018 21:13:40 +0000
Message-ID: <33551.c355853133@nixpkgs.nixlore.dev>
In-Reply-To: <33551@nixpkgs.nixlore.dev>
References: <33551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33551#issuecomment-355853133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quirk in the cmake build system, when detecting libusb: https://github.com/Nuand/bladeRF/blob/fcd775f2b92bcb3cb70781df5824ca7ddfc3e00f/host/cmake/modules/FindLibUSB.cmake#L66

But I don't know the actual root cause.
