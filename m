From: "hotpxl" <hotpxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC and Clang include paths missing
Date: Thu, 13 Aug 2015 08:42:16 +0000
Message-ID: <9230.c130576299@nixpkgs.nixlore.dev>
In-Reply-To: <9230@nixpkgs.nixlore.dev>
References: <9230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9230#issuecomment-130576299
X-GitHub-Login: hotpxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `nixpkgs.gcc5 (gcc-wrapper-5.2.0)` would automatically "upgrade" to `nixpkgs.gcc (gcc-wrapper-4.9.3)` if not set flag keep.
