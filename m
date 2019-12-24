From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Tue, 24 Dec 2019 23:17:43 +0000
Message-ID: <57477.c568810106@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568810106
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have a bunch of options defined on my own, it's actually how I structure my whole config (https://github.com/Infinisil/system), and I do have loads of things enabled, so I guess it makes sense that it's a bit longer. The fact that a *minimal* system already takes almost 3 seconds to evaluate is what's annoying me here, and the fact that it increases over time!
