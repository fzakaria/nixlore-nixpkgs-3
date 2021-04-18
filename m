From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Sun, 18 Apr 2021 09:25:00 +0000
Message-ID: <49894.c821961038@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-821961038
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmm This is likely caused by https://github.com/NixOS/nixpkgs/issues/119779. See also https://github.com/NixOS/nixpkgs/issues/109033 for a bug that doesn't break, but still defeats, ccache. I work around both at https://github.com/leanprover/lean4/blob/b40cf1d1712ae7b1585ecd75a533a5fb3030bded/nix/packages.nix#L18-L31.
