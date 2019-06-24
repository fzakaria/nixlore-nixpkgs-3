From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unp fixes
Date: Mon, 24 Jun 2019 13:38:24 +0000
Message-ID: <63649.c505013625@nixpkgs.nixlore.dev>
In-Reply-To: <63649@nixpkgs.nixlore.dev>
References: <63649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63649#issuecomment-505013625
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this via `nix-review pr --checkout commit 63649`, and was able to run `unp -U` on some random `tar.gz` archive successfully.
