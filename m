From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive cannot compile TikZ examples any more
Date: Mon, 20 Apr 2015 05:51:27 +0000
Message-ID: <2292.c94364102@nixpkgs.nixlore.dev>
In-Reply-To: <2292@nixpkgs.nixlore.dev>
References: <2292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2292#issuecomment-94364102
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because texLivePGF (used by texLive) is still at 2.10, if I replace it by pgf3, I can compile the tex file without errors.  Is there a reason we have separate texLivePGF and pgf packages?
