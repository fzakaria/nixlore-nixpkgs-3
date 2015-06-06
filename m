From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Sat, 06 Jun 2015 14:51:45 +0000
Message-ID: <7402.c109592439@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-109592439
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas: Thanks for the heads up! After experimenting with `gyp2nix`, followed by `cmake2nix` (because gyp is able to generate cmake files), I've now ended up with `ninja2nix`, which I think is probably the most common denominator here, because all of those generators are able to produce ninja rule files. Which in turn would make it not only useful for chromium but a lot of other projects.
