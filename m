From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sat, 14 Jan 2017 16:57:44 +0000
Message-ID: <21822.c272636680@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-272636680
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, tho is it possible to specify something along the line of `">=4.02.1"` then have nix automatically overrides the default if it is older than that, rather than having a broken package? Currently, I have to put this by hand at `./pkgs/top-level/all-packages.nix`.
