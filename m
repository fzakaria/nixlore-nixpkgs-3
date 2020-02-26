From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: Fix pulseaudio tmpfiles structure
Date: Wed, 26 Feb 2020 16:46:38 +0000
Message-ID: <80274.c591526041@nixpkgs.nixlore.dev>
In-Reply-To: <80274@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274#issuecomment-591526041
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, /run isn't going to stick. This would only be an issue for unstable users. 19.09 -> 20.03 should be fine.
