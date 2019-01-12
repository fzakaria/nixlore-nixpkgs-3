From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 08:51:44 +0000
Message-ID: <53828.c453731337@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453731337
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-ran the uefi boot test 17 times in a row. The system was under load for many of these tries. I didn't produce a single timeout. Yet hydra has timed out twice in a row now. Seems fishy.

Increasing the timeout is worth another try I guess.
