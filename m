From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: make language configurable via `config.nix`
Date: Sun, 30 Jul 2017 14:13:42 +0000
Message-ID: <27766.c318904515@nixpkgs.nixlore.dev>
In-Reply-To: <27766@nixpkgs.nixlore.dev>
References: <27766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27766#issuecomment-318904515
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be way easier to configure geogebra using config.nix rather than building an overlay to pass the modified language parameter to the derivation.

You can just override the derivation. Whether you put the override in a overlay or directly in your `config.nix` you can decide.

The `config` set is for configuration of the Nixpkgs package set. Configuration of individual packages should not be in there, at least not in my opinion.
