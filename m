From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetworkManager nixos: add noDns option
Date: Mon, 07 May 2018 07:17:36 +0000
Message-ID: <39921.c386979694@nixpkgs.nixlore.dev>
In-Reply-To: <39921@nixpkgs.nixlore.dev>
References: <39921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39921#issuecomment-386979694
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can deprecate by adding it here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/rename.nix and then removing it accordingly.

When deprecating an option please also add a notice to the release notes.
