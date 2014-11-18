From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Tue, 18 Nov 2014 18:25:35 +0000
Message-ID: <5025.c63519360@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-63519360
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now we can't simply move the wrapper into `xmonad` package because it explicitly uses parts of NixOS configuration (by an old design). This may be however be an opportunity to refactor all this, moving wrappers into separate xmonad-wrapper package (thus avoiding recompiling xmonad each time configuration changes).
