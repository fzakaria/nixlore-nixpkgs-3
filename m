From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazel-remote: init at 57a18163783d3d0cb199ad93bcc788c864ec4140
Date: Fri, 22 Mar 2019 05:26:39 +0000
Message-ID: <55188.c475498525@nixpkgs.nixlore.dev>
In-Reply-To: <55188@nixpkgs.nixlore.dev>
References: <55188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55188#issuecomment-475498525
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bazel-remote` already exists at the top level: https://github.com/NixOS/nixpkgs/blob/52dae14f0c763dd48572058f0f0906166da14c31/pkgs/top-level/all-packages.nix#L8461

You probably want to update/move the existing derivation rather than creating a new one.
