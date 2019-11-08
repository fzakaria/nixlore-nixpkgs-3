From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not allowed to have a loginless system
Date: Fri, 08 Nov 2019 18:33:40 +0000
Message-ID: <73003.c551940953@nixpkgs.nixlore.dev>
In-Reply-To: <73003@nixpkgs.nixlore.dev>
References: <73003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73003#issuecomment-551940953
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of a nixos declaratively defined nixos container, you are not logged out because the root system(d) can generate a root shell without any authentication, which is why I consider this a bug.

Having to "fool" the assertion to actually lock oneself out is another matter, I could live with that but I don't think it's nice behavior.
