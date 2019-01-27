From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.racer-mode: fix default value for RUST_SRC_PATH
Date: Sun, 27 Jan 2019 19:38:01 +0000
Message-ID: <54194.c457947276@nixpkgs.nixlore.dev>
In-Reply-To: <54194@nixpkgs.nixlore.dev>
References: <54194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54194#issuecomment-457947276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see. Alright I think this is fine then, even though it does increase closure size considerably. Currently probably most people won't take advantage of this, as everybody either uses `rustup` or has `RUST_SRC_PATH` set, but for everybody that installs it for the first time, this will be a nice change.
