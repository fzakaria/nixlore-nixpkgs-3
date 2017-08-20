From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open in plasma5 fails when multiple desktop files for the same firefox exist and some are invalid
Date: Sun, 20 Aug 2017 07:49:05 +0000
Message-ID: <24316.c323569722@nixpkgs.nixlore.dev>
In-Reply-To: <24316@nixpkgs.nixlore.dev>
References: <24316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24316#issuecomment-323569722
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reopening, since i just noticed, that the symlink is concrete into a derivation and not adding a gc root
