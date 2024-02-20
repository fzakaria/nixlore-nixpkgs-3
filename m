From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not work with private/ssh dependencies
Date: Tue, 20 Feb 2024 22:49:24 +0000
Message-ID: <37010.c1955248718@nixpkgs.nixlore.dev>
In-Reply-To: <37010@nixpkgs.nixlore.dev>
References: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010#issuecomment-1955248718
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in to say we just ran into this too.

Having some option to opt-in to the impurity of forwarding SSH agent to the Nix sandbox (https://github.com/NixOS/nix/issues/1256) sounds like a decent solution?

If anyone has any other workarounds for this (like overriding the `buildRustPackage` derivation or something somehow) that'd be much appreciated :pray:
