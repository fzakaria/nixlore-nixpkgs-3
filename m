From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vacuum-graphviz does not expose necessary runtime deps
Date: Thu, 04 Sep 2014 09:14:53 +0000
Message-ID: <3957.c54437421@nixpkgs.nixlore.dev>
In-Reply-To: <3957@nixpkgs.nixlore.dev>
References: <3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3957#issuecomment-54437421
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, `vacuum-graphviz` doesn't hard-code the path to `dot` during its build. Instead, it relies on `dot` being found in `$PATH`. Personally, I think that should be changed upstream.
