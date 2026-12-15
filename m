From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:29:41 +0000
Message-ID: <602594.c7719981707@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594#issuecomment-7719981707
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A tests.pnpm.pnpm-workspaces.legacy -A tests.pnpm.pnpm-workspaces.structured -A tests.pnpm.pnpm_12_v4` seems these fail on darwin master... assuming probably due to case insensitive filesystem stuff
