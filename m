From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.9.2 -> 5.9.3
Date: Sun, 27 Dec 2026 08:27:26 +0000
Message-ID: <604492.c8115864893@nixpkgs.nixlore.dev>
In-Reply-To: <604492@nixpkgs.nixlore.dev>
References: <604492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604492#issuecomment-8115864893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will [fix build errors](https://hydra.nixos.org/build/358804803/step/2/log/tail) which appeared after pcre2 update, so I hope that backporting this bump will be okay.
