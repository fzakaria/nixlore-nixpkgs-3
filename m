From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 23:12:04 +0000
Message-ID: <29675.c331746829@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331746829
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh okay.. I'm really not sure. I guess seeing as though we don't reference `oldAttrs` at all, we can just try removing that part? So also remove the parentheses around it too. ..But that doesn't seem right even if it does work.. :confused:

Sorry to be annoying, but could you post an updated version of what your configuration.nix is somewhere now (remember to redact anything private though)? Just so we're on the same page. :raised_hands: And trace will probably help yes.
