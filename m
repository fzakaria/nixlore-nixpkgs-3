From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Wed, 31 Jul 2019 16:45:11 +0000
Message-ID: <64607.c516929008@nixpkgs.nixlore.dev>
In-Reply-To: <64607@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#issuecomment-516929008
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gloaming I believe that should be fine. If you do this please note you need to add a `throw` to `aliases.nix` on `gimpPlugins.ufraw` to explain the backwards incompatible change.

@worldofpeace Hmm... Would it be better to put the `throw` in `pkgs/applications/graphics/gimp/plugins/default.nix` in case some future traveller looks for it there?
