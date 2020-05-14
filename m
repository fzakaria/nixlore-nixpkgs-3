From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: libpod.conf -> containers.conf
Date: Thu, 14 May 2020 14:08:30 +0000
Message-ID: <87792.c628661267@nixpkgs.nixlore.dev>
In-Reply-To: <87792@nixpkgs.nixlore.dev>
References: <87792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87792#issuecomment-628661267
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This file is also used by buildah so we might want to move it out of virtualisation.podman?

Yes, please move it over to `virtualisation.containers` :)
