From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: fix hydra build
Date: Wed, 01 Mar 2017 23:06:00 +0000
Message-ID: <23340.c283500934@nixpkgs.nixlore.dev>
In-Reply-To: <23340@nixpkgs.nixlore.dev>
References: <23340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23340#issuecomment-283500934
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nix-env --upgrade`, but it won't help with the hydra build. Enable the sandbox and you'll get the same issue locally.
