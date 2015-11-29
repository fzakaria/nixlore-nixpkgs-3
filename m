From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Split into multiple derivations
Date: Sun, 29 Nov 2015 17:47:52 +0000
Message-ID: <11349.c160437363@nixpkgs.nixlore.dev>
In-Reply-To: <11349@nixpkgs.nixlore.dev>
References: <11349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11349#issuecomment-160437363
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `preferLocalBuild` for `nix-prefetch-*`. `buildEnv` does it already for the `nix-prefetch-scripts` derivation.
