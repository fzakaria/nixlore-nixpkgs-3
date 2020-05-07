From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: include header files
Date: Thu, 07 May 2020 15:56:19 +0000
Message-ID: <87141.c625341785@nixpkgs.nixlore.dev>
In-Reply-To: <87141@nixpkgs.nixlore.dev>
References: <87141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87141#issuecomment-625341785
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to static library and kept the `.h` files in `$out/include`.

Tried a simple compilation and it works with `-L ${pkgs.wabt}/lib -lwasm-rt-impl -I${pkgs.wabt}/include`.

Not sure how good my CMake addition is though
