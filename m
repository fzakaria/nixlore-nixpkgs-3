From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node: Init mathjax, threejs
Date: Sat, 05 May 2018 23:09:18 +0000
Message-ID: <39405.c386841347@nixpkgs.nixlore.dev>
In-Reply-To: <39405@nixpkgs.nixlore.dev>
References: <39405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39405#issuecomment-386841347
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look at this :)

I did generate this pr with `./generate.sh`. Probably the version in the stable channel is outdated. I re-generated it with `node2nix` build from master.

Now nox-review fails building facette with the error "network getaddrinfo ENOTFOUND registry.npmjs.org registry.npmjs.org:443".

Thats probably because node2nix apparently always updates everything.
