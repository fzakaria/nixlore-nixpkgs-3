From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Tue, 04 Nov 2014 17:48:39 +0000
Message-ID: <4594.c61682927@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-61682927
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Some documentation would be nice too

I love the name and I think I love the concept but I'm not sure yet what the concept is :grin:.

What I do wonder though, is if this is even remotely ready for inclusion into the tree. There are a couple of proposals for declarative user spaces, like #4493 and http://lists.science.uu.nl/pipermail/nix-dev/2014-October/014659.html (which I really like, basically modules are instantiated into services and grouped into environments and then NixOS or NixUP (or Docker or whatever) are responsible for running the environment).

Perhaps it would be better to flesh out NixUP some more in a separate repo that users can clone? I for one will try NixUP out-of-tree right now :beers:.
