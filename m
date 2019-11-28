From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 28 Nov 2019 01:16:44 +0000
Message-ID: <74295.c559303219@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559303219
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I'd say we've agreed on going the #3 route because we won't be removing every single package that depends on pygtk. However, it's only temporary, eventually pygtk will have to be removed. But that's not going to happen right away. It's slightly more demanding on the maintainers to do this for now, but it will cause less a disruption to users.
