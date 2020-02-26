From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/knot-resolver: extraFeatures depends on listenDoH, awkward to workaround
Date: Wed, 26 Feb 2020 14:06:57 +0000
Message-ID: <81109.c591443144@nixpkgs.nixlore.dev>
In-Reply-To: <81109@nixpkgs.nixlore.dev>
References: <81109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81109#issuecomment-591443144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'd probably apply the third one or something similar, as that seems a pure bugfix approach.  That doesn't really prevent us also adding something else like the first or second bullet, but that would probably be later than for 20.03.
