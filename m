From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 16:55:50 +0000
Message-ID: <16807.c231598926@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231598926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch I don't get the "keep" old versions around part. You can rebuild at any time though yes this does take longer. Also note that `m.n+1` must be built with m.n`.

Most distros (nixpkgs included AFAIK) don't like to rely on to many prebuilt binaries, and if they do, they rather avoid changing prebuilt binary too often.
