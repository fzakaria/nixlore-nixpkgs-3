From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom nixpkgs channels
Date: Fri, 30 May 2014 12:48:28 +0000
Message-ID: <2793.c44646674@nixpkgs.nixlore.dev>
In-Reply-To: <2793@nixpkgs.nixlore.dev>
References: <2793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2793#issuecomment-44646674
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you don't necessarily need a "farm" -- just one server running Hydra, and you'll automatically have channels for every  project and/or jobset defined on that server. You can achieve the same thing with`nix-push` of course, if you prefer.
