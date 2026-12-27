From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Sun, 27 Dec 2026 14:46:40 +0000
Message-ID: <590318.c8122982000@nixpkgs.nixlore.dev>
In-Reply-To: <590318@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#issuecomment-8122982000
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! I've tagged you in the PR as well, and the code already does what you recommended. I've used environment variables for passing these settings along because that's how nsncd seems to do things today.
