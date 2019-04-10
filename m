From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codimd: js-sequence-diagrams: use git source rather than the NPM tarball
Date: Wed, 10 Apr 2019 22:47:33 +0000
Message-ID: <59194.c481895401@nixpkgs.nixlore.dev>
In-Reply-To: <59194@nixpkgs.nixlore.dev>
References: <59194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59194#issuecomment-481895401
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be possible right now as `node2nix` generates mismatching hashes when using the git source of `codimd/js-sequence-diagrams` (https://github.com/svanderburg/node2nix/issues/139)
