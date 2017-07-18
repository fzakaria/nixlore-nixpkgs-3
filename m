From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-0.5.1: Build fails
Date: Tue, 18 Jul 2017 15:04:57 +0000
Message-ID: <27438.c316093553@nixpkgs.nixlore.dev>
In-Reply-To: <27438@nixpkgs.nixlore.dev>
References: <27438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27438#issuecomment-316093553
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -f '<nixpkgs>' -iA julia_05 --option build-use-sandbox true` on master fails with the same error message.
