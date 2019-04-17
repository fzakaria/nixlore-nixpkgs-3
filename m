From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome File manager doesn't work in 19.03
Date: Wed, 17 Apr 2019 13:21:26 +0000
Message-ID: <59772.c484087127@nixpkgs.nixlore.dev>
In-Reply-To: <59772@nixpkgs.nixlore.dev>
References: <59772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59772#issuecomment-484087127
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm.  `nix-channel --update` and a `nixos-rebuild switch` seems to have fixed the issue.
