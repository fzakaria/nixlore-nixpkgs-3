From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Update to 11.9.0
Date: Mon, 25 Mar 2019 18:33:15 +0000
Message-ID: <57774.c476324739@nixpkgs.nixlore.dev>
In-Reply-To: <57774@nixpkgs.nixlore.dev>
References: <57774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57774#issuecomment-476324739
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be mixed together with https://github.com/NixOS/nixpkgs/pull/57578.

Can you drop the commit?

What about `gitlab-rails`, which was added to `nixos/modules/services/misc/gitlab.nix`? I don't see it referenced anywhere, and wonder how this can be used…
