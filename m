From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Sun, 12 Oct 2014 20:57:49 +0000
Message-ID: <4493.c58822216@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58822216
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Especially as there is nixos/modules/programs/..., where similar modules are placed. What would you suggest? Where would be the best place to put the modules under?

I will look at it next week, ...

We should move these out-side and make sure that we have default modules for user-profiles such as we can produce user-activation scripts, which can be sourced within shell configurations.

Then these configurations would be used for both NixOS and Nixpkgs user configurations.
