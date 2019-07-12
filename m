From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.scipy: inherit the correct version
Date: Fri, 12 Jul 2019 20:48:30 +0000
Message-ID: <64678.c511028450@nixpkgs.nixlore.dev>
In-Reply-To: <64678@nixpkgs.nixlore.dev>
References: <64678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64678#issuecomment-511028450
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup in https://github.com/NixOS/nixpkgs/pull/64680 because I forgot to also update the fixed output hash. I wonder how this ever worked. Somehow a scipy version must have been in the nix cache under that hash.

> I think we should actually get rid of this top-level version attribute

Agreed, not sure why we would want that in `lib` anyway.
