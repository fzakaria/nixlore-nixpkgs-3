From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: use correct config for armv7l-hf-multiplatform
Date: Sun, 07 Oct 2018 18:00:37 +0000
Message-ID: <47980.c427673329@nixpkgs.nixlore.dev>
In-Reply-To: <47980@nixpkgs.nixlore.dev>
References: <47980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47980#issuecomment-427673329
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a note, native builds use `config = "armv7l-unknown-linux-gnueabihf"`. I didn't check exactly how it works, but I assume that it is elaborated from `builtins.currentSystem = "armv7l-linux"`.
