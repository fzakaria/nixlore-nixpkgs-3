From: "merijnb" <merijnb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace make/build/configure/patchFlags with nix lists
Date: Sun, 27 Oct 2019 13:40:41 +0000
Message-ID: <72085.c546695707@nixpkgs.nixlore.dev>
In-Reply-To: <72085@nixpkgs.nixlore.dev>
References: <72085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72085#issuecomment-546695707
X-GitHub-Login: merijnb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is that the right base branch?

This is debatable. It is intentional, to help the structured-attrs branch to move forward and not be hung up on packages breaking for these small issues. Leaving this in that branch (which is not intended to hit until after 20.03) will make for a lot of churn to keep it in sync with master, so cherry picking this forward earlier seems like a good idea.
