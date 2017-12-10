From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: lazy load aware install
Date: Sun, 10 Dec 2017 14:07:32 +0000
Message-ID: <32539.c350550790@nixpkgs.nixlore.dev>
In-Reply-To: <32539@nixpkgs.nixlore.dev>
References: <32539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32539#issuecomment-350550790
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `cp` was dereferencing all symlinks into copies of the file. I have amended your patch.
