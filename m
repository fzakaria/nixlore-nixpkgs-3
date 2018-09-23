From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sun, 23 Sep 2018 08:54:38 +0000
Message-ID: <47183.c423801616@nixpkgs.nixlore.dev>
In-Reply-To: <47183@nixpkgs.nixlore.dev>
References: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183#issuecomment-423801616
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect reveals that the breaking commit is 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e
