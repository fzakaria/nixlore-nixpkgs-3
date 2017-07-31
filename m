From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: make language configurable via `config.nix`
Date: Mon, 31 Jul 2017 09:51:43 +0000
Message-ID: <27766.c319021635@nixpkgs.nixlore.dev>
In-Reply-To: <27766@nixpkgs.nixlore.dev>
References: <27766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27766#issuecomment-319021635
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your response.

There are two reasons why I implemented this change:

- it feels (at least for me, but I can be wrong) way more convenient to adjust configuration parameters using the `config.nix` rather than overriding derivations to modify parameters.
- I've seen this pattern used by several other packages (e.g. `aegisub`, `avahi`, `blueman` or even `chromium`) so I assumed this is a common approach :-)
