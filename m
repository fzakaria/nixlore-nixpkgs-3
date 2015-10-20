From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Tue, 20 Oct 2015 10:23:46 +0000
Message-ID: <2412.c149513520@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-149513520
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another side-effect is multiple dependencies in tree that collide: https://github.com/NixOS/nixpkgs/commit/98152180cfeb77d976bc4122c402286f31c9082a

Ideally we'd want such tree to error out.
