From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Sat, 17 Nov 2018 18:25:19 +0000
Message-ID: <50427.c439637451@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439637451
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this change, minor for bigger computers, impact weaker computers with low memory?

Some of the smallest ec2 instances can already not instantantiate  nixpkgs.

> On Nov 17, 2018, at 13:07, zimbatm <notifications@github.com> wrote:
>
> This PR has changed from switching the channel name to tweaking ~/.nix-defexpr to allow the unification of prefixes during nix-env -iA installs. I updated the PR description to reflect the new approach. This makes the PR backward-compatible and allows us to update and simplify the documentation.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub, or mute the thread.
