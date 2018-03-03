From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is `nixUnstable` necessary to build Hydra?
Date: Sat, 03 Mar 2018 15:29:11 +0000
Message-ID: <36230.c370155728@nixpkgs.nixlore.dev>
In-Reply-To: <36230@nixpkgs.nixlore.dev>
References: <36230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36230#issuecomment-370155728
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I understand that it depends on Nix internal library code, which I don't think is a problem, I just thought it odd that it depended on `nixUnstable`. I'd expect Hydra to track the stable version of Nix at all times since it is a CI tool.

If we overrode our Hydra installation to change `nixUnstable` to `nix`, what would that break?
