From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found fails to suggest correct output to install
Date: Tue, 30 Jun 2020 12:00:05 +0000
Message-ID: <56576.c651747291@nixpkgs.nixlore.dev>
In-Reply-To: <56576@nixpkgs.nixlore.dev>
References: <56576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56576#issuecomment-651747291
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer `a)`, and since `nix-index` already handles it correctly and also ships a `command-not-found` replacement, I vote to make `nix-index` the default.
