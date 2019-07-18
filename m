From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Thu, 18 Jul 2019 18:32:27 +0000
Message-ID: <64607.c512934825@nixpkgs.nixlore.dev>
In-Reply-To: <64607@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#issuecomment-512934825
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming I believe that should be fine. If you do this please note you need to add a `throw` to `aliases.nix` on `gimpPlugins.ufraw` to explain the backwards incompatible change.
