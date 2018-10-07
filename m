From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/alertmanager: add clusterAdvertiseAddress option
Date: Sun, 07 Oct 2018 22:51:43 +0000
Message-ID: <45302.c427694035@nixpkgs.nixlore.dev>
In-Reply-To: <45302@nixpkgs.nixlore.dev>
References: <45302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45302#issuecomment-427694035
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed anymore since https://github.com/NixOS/nixpkgs/pull/46068 was merged, if necessary just pass the `--cluster.advertise-address` flag.
