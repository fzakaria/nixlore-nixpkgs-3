From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use hiPrio (fix #71300)
Date: Sun, 01 Dec 2019 19:35:13 +0000
Message-ID: <74358.c560149505@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358#issuecomment-560149505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than hardcoding the number, I recommend to use the helpers in lib/meta.nix like `hiPrio` that could be used from all-packages.nix: `alacritty = hiPrio (callPackage ...);`
