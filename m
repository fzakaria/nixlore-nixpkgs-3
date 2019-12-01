From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm3: init at 3.0.0 (help wanted)
Date: Sun, 01 Dec 2019 19:22:04 +0000
Message-ID: <73916.c560147975@nixpkgs.nixlore.dev>
In-Reply-To: <73916@nixpkgs.nixlore.dev>
References: <73916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73916#issuecomment-560147975
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the looks of the `buildGoPackage` implementation

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix

you might want to try implementing a preInstall hook. I'm not terribly familiar with the infrastructure around building Go packages, so I might be a ways off!
