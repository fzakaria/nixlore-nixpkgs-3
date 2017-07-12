From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Wed, 12 Jul 2017 14:09:16 +0000
Message-ID: <27313.c314780765@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313#issuecomment-314780765
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: hmm, is it common to have symlinks in your nixpkgs? Most people just build from a nixpkgs checkout with a few additional commits on top, I'd assume. And the nixpkgs repo currently contains not a single symlink.
