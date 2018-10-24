From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p broke in latest NixOS release
Date: Wed, 24 Oct 2018 15:24:28 +0000
Message-ID: <49029.c432704840@nixpkgs.nixlore.dev>
In-Reply-To: <49029@nixpkgs.nixlore.dev>
References: <49029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49029#issuecomment-432704840
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh apparently the `<path>` syntax is invalid in `nix-shell -p`  It needs to be `<package name>`
