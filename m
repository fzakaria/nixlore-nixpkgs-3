From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Semi-automated Emacs package updates
Date: Tue, 14 Nov 2017 19:44:35 +0000
Message-ID: <31334.c344375008@nixpkgs.nixlore.dev>
In-Reply-To: <31334@nixpkgs.nixlore.dev>
References: <31334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31334#issuecomment-344375008
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman `emacs -L . --batch -f batch-byte-compile *.el` in `pkgs/build-support/emacs/trivial.nix`.
