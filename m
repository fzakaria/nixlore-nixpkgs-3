From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Fri, 26 Oct 2018 01:00:29 +0000
Message-ID: <45919.c433252747@nixpkgs.nixlore.dev>
In-Reply-To: <45919@nixpkgs.nixlore.dev>
References: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919#issuecomment-433252747
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance this could be packaged as an optional replacement? Either a separate package with a different command name, or a NixOS module option like `programs.nixos-rebuild.enableExperimental = true;`?
