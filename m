From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Tue, 21 May 2019 22:19:48 +0000
Message-ID: <50618.c494580238@nixpkgs.nixlore.dev>
In-Reply-To: <50618@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#issuecomment-494580238
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd.tmpfiles` wouldn't work as we need it to persist across node restarts.

It's a bit of a misnomer, but that option can in fact be used for non-temporary files/directories as well, and that is in fact the most common usage for it in NixOS.
