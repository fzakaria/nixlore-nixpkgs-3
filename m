From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: init at 1.2.0
Date: Sat, 15 Apr 2017 15:01:33 +0000
Message-ID: <24927.c294298559@nixpkgs.nixlore.dev>
In-Reply-To: <24927@nixpkgs.nixlore.dev>
References: <24927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24927#issuecomment-294298559
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not include this package in nixpkgs, as we have the mozilla overlay which gives us the very same functionality, but on a nix-level.

I'd opt for rejecting this PR.
