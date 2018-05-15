From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for SSL in ocamlPackage.conduit.
Date: Tue, 15 May 2018 14:58:19 +0000
Message-ID: <40552.c389198429@nixpkgs.nixlore.dev>
In-Reply-To: <40552@nixpkgs.nixlore.dev>
References: <40552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40552#issuecomment-389198429
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change should go to `conduit/lwt-unix.nix`: it does not impact the `conduit` library, only the `conduit-lwt-unix` library.
