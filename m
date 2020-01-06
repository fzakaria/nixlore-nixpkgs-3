From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Mon, 06 Jan 2020 15:51:09 +0000
Message-ID: <76825.c571191990@nixpkgs.nixlore.dev>
In-Reply-To: <76825@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#issuecomment-571191990
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to figure out why my local system computes a different modSha256 than the builder, but both seem to work. If it matters, I am importing the package locally on my own machine via `/etc/nixos/configuration.nix` until it's upstream.

I have updated the PR with what the builder suggests.
