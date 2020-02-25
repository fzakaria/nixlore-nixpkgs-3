From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.msgpack: 0.6.2 -> 1.0.0
Date: Tue, 25 Feb 2020 19:52:02 +0000
Message-ID: <81047.c591037379@nixpkgs.nixlore.dev>
In-Reply-To: <81047@nixpkgs.nixlore.dev>
References: <81047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81047#issuecomment-591037379
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of failures coming in from `nixpkgs-review`, I think we might need to split this into `msgpack_0_6_2` and `msgpack` to account for the ~20 or so pkgs that don't work with 1.0
