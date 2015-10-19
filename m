From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow to install nix under custom NIX_STORE_DIR
Date: Mon, 19 Oct 2015 09:00:19 +0000
Message-ID: <10472.c149151301@nixpkgs.nixlore.dev>
In-Reply-To: <10472@nixpkgs.nixlore.dev>
References: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472#issuecomment-149151301
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't work because the binaries downloaded by the installer are not relocatable (they have to be installed in `/nix/store` due to RPATHs etc.).
