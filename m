From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:58:16 +0000
Message-ID: <19168.c250988393@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168#issuecomment-250988393
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that it's already in release-16.09 (only checked master and staging-16.09).
@ttuegel ah I see. Things like drag and drop (new in 1.10) may work if mesa provides an older version...

Here's the source for my previous [theory](https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-244786154) (old nix-env on new nixos)

I don't even know whether non-nixos users are affected.
