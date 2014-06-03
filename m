From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: myEnvFun for IPython with Nix on openSuse host
Date: Tue, 03 Jun 2014 18:31:21 +0000
Message-ID: <2818.c45002675@nixpkgs.nixlore.dev>
In-Reply-To: <2818@nixpkgs.nixlore.dev>
References: <2818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2818#issuecomment-45002675
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that checking for $IN_NIX_SHELL is not enough in the gdk-pixbuf setup.sh. I'd like to implement the proposal in #247 , where we create a loaders.cache for a set of packages (I think only gdk-pixbuf and librsvg have loaders at all), and use that instead of creating it for every package using gdk-pixbuf.
