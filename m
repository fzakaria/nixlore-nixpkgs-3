From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio on NixOS: set it as default for openal/libao if enabled
Date: Mon, 27 Nov 2017 02:52:29 +0000
Message-ID: <32078.c347065857@nixpkgs.nixlore.dev>
In-Reply-To: <32078@nixpkgs.nixlore.dev>
References: <32078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32078#issuecomment-347065857
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we try to make things as unsurprising as possible, then I would imagine that enabling pulseaudio would make the various audio systems use that and this is what is done here. If a user has a libao/openal configuration file in $HOME, that will take priority anyway so this should be perfectly safe.
