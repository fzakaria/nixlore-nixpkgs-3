From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.coredump: add kernel version conditions
Date: Sun, 20 Dec 2026 01:35:26 +0000
Message-ID: <604888.r6427559644@nixpkgs.nixlore.dev>
In-Reply-To: <604888@nixpkgs.nixlore.dev>
References: <604888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604888#pullrequestreview-6427559644
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

works with both linux 6.18.68 (condition unmet, systemd-coredumpd not running) and 7.3.9 (condition met, systemd-coredumpd running)

thank you for the quick fix

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
