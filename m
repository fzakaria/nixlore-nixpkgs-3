From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.mathics is broken
Date: Sat, 29 Feb 2020 22:50:30 +0000
Message-ID: <80055.c593002672@nixpkgs.nixlore.dev>
In-Reply-To: <80055@nixpkgs.nixlore.dev>
References: <80055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80055#issuecomment-593002672
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same error with `nix-env -iA nixos.mkdocs` on the 20.03 beta channel. I think it also happens on Master. It used to work (maybe a few weeks ago? if I have time I'll bisect).
