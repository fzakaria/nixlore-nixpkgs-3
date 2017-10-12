From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snapcast: init at 0.11.1
Date: Thu, 12 Oct 2017 05:27:51 +0000
Message-ID: <30323.c336024625@nixpkgs.nixlore.dev>
In-Reply-To: <30323@nixpkgs.nixlore.dev>
References: <30323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30323#issuecomment-336024625
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server and client derivations are ALMOST exactly the same - please use a function instead. You can use this as a reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/vala/default.nix
