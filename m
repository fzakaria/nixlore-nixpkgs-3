From: "Mausimux" <Mausimux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: 3.7.0 -> 3.8.0
Date: Mon, 21 Dec 2026 01:55:55 +0000
Message-ID: <605196.c7899088794@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196#issuecomment-7899088794
X-GitHub-Login: Mausimux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221015555.3elZKdHxPVf1R_3z9rSoYAF74o-dzt_SrY6_1svAfsg@z>

> Typically when you update a package in nixpkgs that has an update script, you want to use that instead of manually. What I do is go to the root of a nixpkgs checkout and run

Noted!

> `GITHUB_TOKEN=$(gh auth token) nix-shell maintainers/scripts/update.nix --argstr package millennium --argstr skip-prompt true`

I just ran this but nothing changed. I must be doing something wrong :p
