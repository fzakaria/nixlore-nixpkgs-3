From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 13:57:34 +0000
Message-ID: <609195.c8223173940@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8223173940
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with these being channel blockers. One company's software that is not depended on by core nixos usecases should not block a channel. If it breaks, well, ideally enterprises relying on your software aren't using the latest nixpkgs-unstable commits as soon as they come out, that would be silly.
