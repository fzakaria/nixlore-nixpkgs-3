From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Sat, 10 Dec 2016 11:20:54 +0000
Message-ID: <20844.c266201127@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-266201127
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell update.nix --argstr package firefox-bin` results in ```error: Package with an attribute name `firefox-bin` does have an `passthru.updateScript` defined.``` while `nix-shell update.nix --argstr maintainer garbas` works fine. Did I miss something?
