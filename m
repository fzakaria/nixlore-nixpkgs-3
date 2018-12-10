From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 15:34:41 +0000
Message-ID: <51797.c445858166@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445858166
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but taking this feature to its logical conclusion will require it. (Which may or may not be a problem)

I am not sure why you keep thinking this. What is this logical conclusion you are referring to. Could you elaborate? Again, the configuration itself has no effect on lib, you might change `pkgs.lib`, but this will not effect any other references to lib, just like it does not right now.

> Most changes will not be like this, so I hope that this pull request will not stop you from contributing in the future.

Quite the contrary, almost any change made outside Nix packages and NixOS (application) modules will be like that.
