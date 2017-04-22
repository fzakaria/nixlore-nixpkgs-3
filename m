From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 22 Apr 2017 07:56:35 +0000
Message-ID: <24844.c296356046@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-296356046
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this would break [this hack for changing freetype behaviour](https://mailman.science.uu.nl/pipermail/nix-dev/2017-April/023458.html) — at least in its current form. It should of course still work using `LD_PRELOAD` (which may be a better idea in general).
