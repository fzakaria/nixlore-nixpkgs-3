From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update spotify to 0.9.0.133
Date: Fri, 03 May 2013 09:40:08 +0000
Message-ID: <498.c17386167@nixpkgs.nixlore.dev>
In-Reply-To: <498@nixpkgs.nixlore.dev>
References: <498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498#issuecomment-17386167
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a cronjob (unrelated to Hydra) that mirrors tarballs to nixos.org/tarballs, but it only mirrors packages that are built as part of the Nixpkgs channel. Which spotify isn't because it's unfree.

If spotify's license allows redistributing the binaries, we could manually add them to nixos.org/tarballs.
