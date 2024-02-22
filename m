From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 22 Feb 2024 16:33:30 +0000
Message-ID: <67576.c1959823388@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-1959823388
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few changes that need to be made for 2.99.18 (adjust a patch file, disable an image format that's not packaged)

I have 2.99.18 tested and running here https://git.sr.ht/~fd/nix-configs/tree/main/item/pkgs/gimp-devel/default.nix
