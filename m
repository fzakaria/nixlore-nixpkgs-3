From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 24 Sep 2015 20:42:18 +0000
Message-ID: <9215.c143045128@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-143045128
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I can confirm this, but only when running `nix-env -qas` (which I never do because it usually throws an exception on darwin, `nix-env -qaP` works quite well for searching).

Given that this only happens for `nix-env -qas`, I'm inclined to believe it has something to do with nix itself, not nixpkgs. So we probably want to move this issue to the nix repo. /cc @edolstra
