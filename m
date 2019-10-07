From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on i3 config on nixos-unstable channel
Date: Mon, 07 Oct 2019 21:25:08 +0000
Message-ID: <70436.c539211059@nixpkgs.nixlore.dev>
In-Reply-To: <70436@nixpkgs.nixlore.dev>
References: <70436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70436#issuecomment-539211059
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written in the documentation, if no `configFile` is provided `$HOME/.i3/config` will be used. By looking at the module's source, this is not caused by Nix, but by i3.
