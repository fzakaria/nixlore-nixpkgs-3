From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Mon, 17 Nov 2014 19:40:56 +0000
Message-ID: <4963.c63362614@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-63362614
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"About cross-compiling a full NixOS system:
I personally think that cross-compiling a full GNU/Linux distro is a lot of pain. My idea has been to cross-compile a minimal NixOS system, and then build anything beyond that "natively" in VMs"

I would like a cross-compiled NixOS system to be "fully" supported, not just to help with bootstraping. This is for 2 reasons: compilation speed (VMs are slow) and practicality (not having to set up and manage a VM).
