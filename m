From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add the Unlicense
Date: Wed, 22 Oct 2014 18:28:32 +0000
Message-ID: <4618.c60131845@nixpkgs.nixlore.dev>
In-Reply-To: <4618@nixpkgs.nixlore.dev>
References: <4618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4618#issuecomment-60131845
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact there is at least [`youtube-dl`](https://github.com/rg3/youtube-dl) [in the nixpkgs](https://github.com/NixOS/nixpkgs/blob/9adbb292dc6f88214f7d386170ebd7e2eec27ecd/pkgs/tools/misc/youtube-dl/default.nix) which is using the Unlicense, but it's currently not specified in its expression.

I'm updating this PR to include the license in the `youtube-dl` expression.
