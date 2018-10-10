From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Wed, 10 Oct 2018 11:42:39 +0000
Message-ID: <47921.c428540320@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-428540320
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, an ad-hoc install will not work because a NixOS module is used to _install_ fonts. Fonts don't provide an executable, so you won't see anything new in the command line. What does your configuration.nix look like?
