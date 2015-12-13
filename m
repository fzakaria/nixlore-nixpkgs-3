From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Sun, 13 Dec 2015 19:55:11 +0000
Message-ID: <11658.c164293315@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164293315
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that what `virtualisation.libvirtd.extraConfig` is for? Based on the comment above these lines, I'd say the overwriting is intentional.
