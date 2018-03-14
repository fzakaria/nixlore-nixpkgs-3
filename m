From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Wed, 14 Mar 2018 12:47:36 +0000
Message-ID: <36940.c373008489@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-373008489
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT it was already the case that the package didn't contain documentation, docs were built but then discarded in post fixup (you can see it in the last successful Hydra build - https://hydra.nixos.org/build/70666909/log). Further `gtk-doc` and `gnome2.gtk-doc` appear to be the same thing so I'm not sure what else to try..
