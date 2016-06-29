From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Wed, 29 Jun 2016 13:13:46 +0000
Message-ID: <16017.c229351510@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-229351510
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By getting rid of go-packages.nix, rclone has removed (introduced by #15852).

I wanted to use `go2nix save` to rebuild the derivation. But how can I populate GOPATH with all the dependencies for rclone (on NixOS)?
