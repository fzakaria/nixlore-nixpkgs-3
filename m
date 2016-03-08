From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Splix version breaks printing on Samsung ML-2510
Date: Tue, 08 Mar 2016 18:23:31 +0000
Message-ID: <13734.c193901166@nixpkgs.nixlore.dev>
In-Reply-To: <13734@nixpkgs.nixlore.dev>
References: <13734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13734#issuecomment-193901166
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti btw, if you could verify, that gutenprint's `cups-genppdupdates` can fix this case (and then presumably others as well) without recreating the printer, then we could use that as a nixos activation hook for cups, to save others the trouble.
