From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: inherit preUnpack
Date: Tue, 30 May 2017 10:23:39 +0000
Message-ID: <26206.c304837217@nixpkgs.nixlore.dev>
In-Reply-To: <26206@nixpkgs.nixlore.dev>
References: <26206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26206#issuecomment-304837217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `preUnpack` provide convenient access to the source code? We have also `cargoDepsHook` and `cargoUpdateHook` to patch `Cargo.toml`. There might be still other use cases for `preUnpack`, I am not aware of though.
