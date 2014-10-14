From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Tue, 14 Oct 2014 21:36:09 +0000
Message-ID: <4493.c59120842@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59120842
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468, I will probably take a few lines from the nixpkgs modificcation that you made, but by intent is to add a new directory at the top-level of nixpkgs, and make it such as the files which are under programs, can be shared by both nixos and this user-environment configuration.

Thus these program specific configurations would have to be valid modules for both the user-environment configuration and nixos configurations (when possible).

This way we would have a declarative way to define user-environments.

I still have some work to do on the nix/secret branch, and I will get back to this ASAP.
