From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: take libusb include path from pkg-config
Date: Sat, 22 Oct 2016 20:44:52 +0000
Message-ID: <19734.c255552920@nixpkgs.nixlore.dev>
In-Reply-To: <19734@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734#issuecomment-255552920
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of optional build dependencies is still incomplete, but I believe that libusb was already an optional build dependency before. This change will only fix a glitch that was preventing libusb from being used if it is there.
