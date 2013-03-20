From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chicken-4.8.1
Date: Wed, 20 Mar 2013 20:42:35 +0000
Message-ID: <396.c15202095@nixpkgs.nixlore.dev>
In-Reply-To: <396@nixpkgs.nixlore.dev>
References: <396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396#issuecomment-15202095
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you forgot a call to the new package in `pkgs/top-level/all-packages.nix`. See step #4 in http://hydra.nixos.org/build/4456366/download/2/manual/#chap-quick-start
