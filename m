From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/keymap: non-deterministic failures
Date: Wed, 25 Apr 2018 09:20:11 +0000
Message-ID: <39330.c384220911@nixpkgs.nixlore.dev>
In-Reply-To: <39330@nixpkgs.nixlore.dev>
References: <39330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39330#issuecomment-384220911
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#39400 was reverted in release-18.03 due to another non-deterministic failure. 

#39473 attempts to alleviate this, and we're tracking its progress on Hydra for backport into stable.
