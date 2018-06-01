From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 01 Jun 2018 02:55:42 +0000
Message-ID: <41340.c393743466@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-393743466
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we use GCC spec files instead of command line arguments?

@ElvishJerricco I don't know that. It may well be that `gcc` still passes options to `cc1` via the env var if we do it, but I'm not familiar with them.

Do you know how to use them? If yes, could you make a small example that we can `strace` to check?
