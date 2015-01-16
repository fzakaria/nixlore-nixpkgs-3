From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Fri, 16 Jan 2015 11:28:39 +0000
Message-ID: <5542.c70241278@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70241278
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you are kinda right, i must admit that i'm sometimes kinda angry on
the way things are in nixos, especially because they are so nixos centric,
but i(and many other people) would like to use nixos services on anything
but nixos.

Actually your solution is pretty good, the only thing i don't like is how
resources are handled If you take a look into my service abstraction layer
approach, you can see i took a different approach, where services asks for
resources and they are handled and provided by some other abstraction.

@offlinehacker https://github.com/offlinehacker I think nixos doesn't
solve all problems well - eg moving a live PHP project from one server to
another cannot just be expressed in a configuration.nix file .. For this
reason I wonder which is the most important task to work on. Still
nixos/nixpkgs could be a starting point to get there. But that's a
different story.

—
Reply to this email directly or view it on GitHub
https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70181926.
