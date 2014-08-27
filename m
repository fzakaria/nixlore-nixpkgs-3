From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Don't use --tmpdir for mktemp
Date: Wed, 27 Aug 2014 09:09:41 +0000
Message-ID: <3806.c53544336@nixpkgs.nixlore.dev>
In-Reply-To: <3806@nixpkgs.nixlore.dev>
References: <3806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3806#issuecomment-53544336
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `-p` implies `-t` it should be considered deprecated too :-)
