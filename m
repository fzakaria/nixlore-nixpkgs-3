From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user not removed + home directory not created + NixOS confused
Date: Wed, 16 Nov 2016 20:19:52 +0000
Message-ID: <20406.c261059873@nixpkgs.nixlore.dev>
In-Reply-To: <20406@nixpkgs.nixlore.dev>
References: <20406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20406#issuecomment-261059873
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using [`users.mutableUsers`](https://github.com/NixOS/nixpkgs/blob/release-16.09/nixos/modules/config/users-groups.nix#L396)?
