From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: add module
Date: Tue, 04 Apr 2023 19:03:37 +0000
Message-ID: <40619.c1496459269@nixpkgs.nixlore.dev>
In-Reply-To: <40619@nixpkgs.nixlore.dev>
References: <40619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40619#issuecomment-1496459269
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be under `services.xss-lock` instead of `programs.xss-lock`?
I mean, it is basically just a wrapper for `systemd.user.services.xss-lock`...
