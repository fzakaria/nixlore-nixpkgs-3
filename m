From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.5.0 -> 0.6.0
Date: Wed, 27 Nov 2019 07:38:14 +0000
Message-ID: <74308.c558968213@nixpkgs.nixlore.dev>
In-Reply-To: <74308@nixpkgs.nixlore.dev>
References: <74308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74308#issuecomment-558968213
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `aarch64` failure is related to either `rawkey` (dependency) or `x11` (dependency via `rawkey`) - `x11` didn't build for me on `aarch64-unknown-linux-gnu`.
