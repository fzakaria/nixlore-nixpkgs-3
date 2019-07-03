From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 03:37:06 +0000
Message-ID: <64221.c507924615@nixpkgs.nixlore.dev>
In-Reply-To: <64221@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#issuecomment-507924615
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .. now i feel terrible, `pythonPackages.google-music-scripts: fix build`, that way the ofBorg bot is able to build the package that is listed prior to the ':'
> 
> https://github.com/NixOS/ofborg#automatic-building

`google-music-scripts` isn't a package, it's an application, so I think this is correct. Unless I've misunderstood?
