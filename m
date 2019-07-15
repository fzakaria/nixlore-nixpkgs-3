From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Mon, 15 Jul 2019 21:17:36 +0000
Message-ID: <64560.c511573607@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-511573607
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs, just made that change along with adding `withNodeJs = true;` and I'm still experiencing the same issue with `coc-eslint` 😞.

https://github.com/malob/nixpkgs/blob/b6180d931ae09c288efb94d52352352786cd8900/overlays/neovim.nix#L37-L68
