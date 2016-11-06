From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak finding gstreamer plugins in $NIX_PROFILES
Date: Sun, 06 Nov 2016 21:56:25 +0000
Message-ID: <20207.c258713949@nixpkgs.nixlore.dev>
In-Reply-To: <20207@nixpkgs.nixlore.dev>
References: <20207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20207#issuecomment-258713949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, picked to 16.09 as well. Still, multiple outputs generally behave differently than intended due to the default nix version not containing some relatively old patches https://github.com/NixOS/nixpkgs/issues/19761#issuecomment-255533511. When/if that gets fixed, people will _no longer_ get the `$dev` outputs in environments by default...
