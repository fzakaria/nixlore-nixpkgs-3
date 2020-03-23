From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.37.0 -> 0.38.1
Date: Mon, 23 Mar 2020 04:22:36 +0000
Message-ID: <83179.c602377209@nixpkgs.nixlore.dev>
In-Reply-To: <83179@nixpkgs.nixlore.dev>
References: <83179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83179#issuecomment-602377209
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds if I use:
```nix
buildInputs = stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ] ++ [ pkg-config openssl ];
```
