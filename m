From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Sun, 11 Mar 2018 15:00:14 +0000
Message-ID: <20637.c372121745@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-372121745
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately yarn2nix depends on Import From Derivation (IDF) to work, and it's not enabled on ofborg and hydra. yarn2nix can be used from nixpkgs but other packages in nixpkgs can't use it.

See https://github.com/NixOS/nixpkgs/pull/35334
