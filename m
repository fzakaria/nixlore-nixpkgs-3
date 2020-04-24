From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcbor doesn't install their `pkgconfig` files correctly
Date: Fri, 24 Apr 2020 14:10:17 +0000
Message-ID: <85932.c619033901@nixpkgs.nixlore.dev>
In-Reply-To: <85932@nixpkgs.nixlore.dev>
References: <85932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85932#issuecomment-619033901
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you were wondering "Why did this work in the first place"

libfido2 has the following workaround in their makefile:

https://github.com/Yubico/libfido2/blob/68c06c15d847a88d5b54a4a4342fe7dc01e24508/CMakeLists.txt#L84
