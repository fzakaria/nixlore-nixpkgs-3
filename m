From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Wed, 19 Jun 2019 14:00:00 +0000
Message-ID: <63522.c503573369@nixpkgs.nixlore.dev>
In-Reply-To: <63522@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522#issuecomment-503573369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we make it so if either `preInstall` or `postInstall` are present their hooks are ran in `installPhase` but not required? We also need it to be applied for darwin.
