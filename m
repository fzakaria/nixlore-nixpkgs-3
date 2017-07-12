From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 18:21:10 +0000
Message-ID: <27322.c314854583@nixpkgs.nixlore.dev>
In-Reply-To: <27322@nixpkgs.nixlore.dev>
References: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322#issuecomment-314854583
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding is necessary because the derivation on hackage-packages.nix was not created with `--compiler ghcjs`.

Yes, I understand that. But other people might not, and it would be great if you could document the purpose of the override *in the source code* so could that casual readers who look at that file can see what is going on without having to resort to `git annotate` and whatnot.
