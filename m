From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: `set -u` everywhere
Date: Tue, 19 Nov 2019 13:37:02 +0000
Message-ID: <72347.c555510766@nixpkgs.nixlore.dev>
In-Reply-To: <72347@nixpkgs.nixlore.dev>
References: <72347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72347#issuecomment-555510766
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtWrapperArgs is fixed with ef43c5f5d928758d15cd42b18454e7145a163331. Now there are issues left with the setup hooks of both plasma5 packages and kdeFrameworks packages.
`pkgs/desktops/plasma-5/default.nix`
`pkgs/development/libraries/kde-frameworks/default.nix`
Looked into this briefly, https://github.com/NixOS/nixpkgs/pull/73756
