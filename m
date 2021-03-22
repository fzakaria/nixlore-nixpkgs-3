From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 13:11:29 +0000
Message-ID: <81490.c804049352@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804049352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure yet if I'm in favor of this, but if it gets merged, we'll also need

* a note in the release-notes.
* IMHO having this flag set (commented out though) in `nixos-generate-config.pl`
