From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 18:14:53 +0000
Message-ID: <51025.c442549652@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442549652
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you look at the NIX_PATH and verify none of paths are broken symlinks?
