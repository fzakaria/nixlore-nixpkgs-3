From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote
Date: Sat, 23 Sep 2017 15:29:36 +0000
Message-ID: <29671.c331642857@nixpkgs.nixlore.dev>
In-Reply-To: <29671@nixpkgs.nixlore.dev>
References: <29671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29671#issuecomment-331642857
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If no, I guess removing the dot-sty in the
asymptote installer is the only reasonable path.

Or "hiding" the texmf folder? We could create a wrapper derivation for asymptote with symlinks. Or maybe multiple outputs?
