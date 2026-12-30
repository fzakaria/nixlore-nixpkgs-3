From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add option to preserve booted system
Date: Wed, 30 Dec 2026 12:37:21 +0000
Message-ID: <549661.r6560253101@nixpkgs.nixlore.dev>
In-Reply-To: <549661@nixpkgs.nixlore.dev>
References: <549661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549661#pullrequestreview-6560253101
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice! I've had a long-running TODO to prevent this.

Could you rebase onto master? It'd also be good to have the test set configurationLimit = 1 so it actually covers evicting the booted generation.
