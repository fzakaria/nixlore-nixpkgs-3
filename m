From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow to install nix under custom NIX_STORE_DIR
Date: Mon, 19 Oct 2015 10:05:58 +0000
Message-ID: <10472.c149173039@nixpkgs.nixlore.dev>
In-Reply-To: <10472@nixpkgs.nixlore.dev>
References: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472#issuecomment-149173039
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the installer basically download a closure of nix package where all binaries are built assuming that libraries are in /nix/store? How much effort would it be to make it relocatable somehow? Maybe a patcher? Or some sort of loader hack?
