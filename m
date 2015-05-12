From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add package: terraform
Date: Tue, 12 May 2015 15:16:06 +0000
Message-ID: <7821.c101317423@nixpkgs.nixlore.dev>
In-Reply-To: <7821@nixpkgs.nixlore.dev>
References: <7821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7821#issuecomment-101317423
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you seen go-packages.nix and `buildGoPackage` machinery? It seems like it would simplify this and help us keep a consistent pattern. I realize that consul currently uses the old pattern but I don't think we should keep using that one unless we have to.
