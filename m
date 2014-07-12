From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Sat, 12 Jul 2014 21:13:19 +0000
Message-ID: <3220.c48824248@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-48824248
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles, yes, -j can parallelize the process that builds a  sandbox, for instance, by building multiple libraries at once. We don't do that in Nix, though. We could pass -j to the build command, I suppose, but would it have any effect in our builds? To my understanding, it would not.
