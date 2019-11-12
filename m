From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.18 -> 10.3.20
Date: Tue, 12 Nov 2019 19:53:21 +0000
Message-ID: <73267.c553086596@nixpkgs.nixlore.dev>
In-Reply-To: <73267@nixpkgs.nixlore.dev>
References: <73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73267#issuecomment-553086596
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok forget that failure. I suspect what happened was `nix-review` just applied my staged changes (removing the patch) on top of the current nixpkgs instead of using the commit I had checked out. That would be explained by a variable named `CRYPT_LIBS` being broken. I'll let you know when my rebuild finishes.
