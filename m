From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: wrap `healthchecks-manage` with systemd-run
Date: Wed, 23 Dec 2026 01:47:21 +0000
Message-ID: <606231.c7975419388@nixpkgs.nixlore.dev>
In-Reply-To: <606231@nixpkgs.nixlore.dev>
References: <606231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606231#issuecomment-7975419388
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test builds on my local machine, but `nixpkgs-review pr 606231 --systems "x86_64-linux" --extra-nixpkgs-config '{ allowBroken = true; }' -p healthchecks --tests` does not want to try and build `healthchecks.tests.healthchecks` since it's "broken".
