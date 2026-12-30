From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 14:16:28 +0000
Message-ID: <609195.c8223687395@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8223687395
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree with these being channel blockers. One company's software that is not depended on by core nixos usecases should not block a channel. If it breaks, well, ideally enterprises relying on your software aren't using the latest nixpkgs-unstable commits as soon as they come out, that would be silly.

I'm not sure what you're talking about, devenv is an OSS tool just like Nix flakes. There might be some enterprises using it, but it's mostly Nix developers.

Thousands of people depend on it and when it breaks, that creates a bad look on nixpkgs.

I wish we'd create a policy that more packages would be part of blockers and people willing to maintain them :raised_hands:
