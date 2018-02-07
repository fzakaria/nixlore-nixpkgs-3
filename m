From: "jacobdillon" <jacobdillon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox doesn't see host pulseaudio, audio doesn't work
Date: Wed, 07 Feb 2018 22:46:32 +0000
Message-ID: <34712.c363937376@nixpkgs.nixlore.dev>
In-Reply-To: <34712@nixpkgs.nixlore.dev>
References: <34712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34712#issuecomment-363937376
X-GitHub-Login: jacobdillon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `{ pulseaudio = true; }` to `~/.config/nixpkgs/config.nix` and reinstalling firefox worked!  Thank you!
