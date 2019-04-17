From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: No such file or directory with User Env
Date: Wed, 17 Apr 2019 16:50:28 +0000
Message-ID: <59725.c484171987@nixpkgs.nixlore.dev>
In-Reply-To: <59725@nixpkgs.nixlore.dev>
References: <59725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59725#issuecomment-484171987
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like a recurring design issue in Nix from personal experience. A similar situation for me is occurring with my LaTeX path interacting with Anki in #59091. Are there any broader discussions about conflicts between environments being at odds with reproducibility and declarativeness? What's the heuristic for solving issues where packages launch *perfectly fine* in `nix-shell`, and fail in `nix-env`?

@Synthetica9 thanks, will try soon--probably tomorrow.
