From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Mon, 16 Sep 2019 08:23:17 +0000
Message-ID: <2878.c531683530@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-531683530
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb the link you gave makes a docker image with Nix, not NixOS. There's no systemd running, no way to declare which services run etc.
