From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku: 3.6 -> 3.7
Date: Sun, 01 Apr 2018 17:03:48 +0000
Message-ID: <38104.c377800827@nixpkgs.nixlore.dev>
In-Reply-To: <38104@nixpkgs.nixlore.dev>
References: <38104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38104#issuecomment-377800827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are indeed, the logs indicate that a local version of the package could not be found (because of the == requirement and Nix has not that exact version), so it tried to fetch it from online, which was prevented by the sandbox.
