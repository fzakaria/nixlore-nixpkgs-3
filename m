From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Mon, 15 Apr 2019 07:55:43 +0000
Message-ID: <58960.c483147063@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-483147063
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the autocomplete scripts in a `postInstall` directive, ~~since I saw these examples were overriding `installPhase` (which I kinda don't like, always prefer builtin to handwritten)~~ _edit: turns out only `kubectx` does that_ . The files end up where they need to be, and the derivation builds fine.
Oh and I bumped to `0.0.3` while we're at it.
