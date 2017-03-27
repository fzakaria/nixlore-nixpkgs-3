From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Mon, 27 Mar 2017 10:37:23 +0000
Message-ID: <22340.c289416619@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-289416619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I suppose I won't enable profiling builds on `hydra.nixos.org` at all since there is no obvious solution how to do it in a way that's sufficiently beneficial for our users to warrant the costs such a change would incur. I'll leave the ticket open for now, nut I'll remove the `17.03` label.
