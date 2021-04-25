From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lektor: JavaScript files (and maybe other "static" files) missing
Date: Sun, 25 Apr 2021 07:27:27 +0000
Message-ID: <85476.c826273719@nixpkgs.nixlore.dev>
In-Reply-To: <85476@nixpkgs.nixlore.dev>
References: <85476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85476#issuecomment-826273719
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [panel](https://github.com/NixOS/nixpkgs/commit/c6ed6450c9357c95d542b60e866b82f2475afb16) we now use node2nix.
(probably removing [this line](https://github.com/holoviz/panel/blob/d61cbb45772b6e56e994e528d22f4e66f9b9ad7b/setup.py#L90) would be sufficient if we were to build from sdist)
