From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 18 Apr 2020 23:48:37 +0000
Message-ID: <85463.c615982435@nixpkgs.nixlore.dev>
In-Reply-To: <85463@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#issuecomment-615982435
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd like to actually test this, I have a module-ish sufficient [here](https://github.com/bqv/nixos/raw/live/profiles/misc/guix.nix) that allows me to `guix environment -C guix --ad-hoc bash vim guile-json` (which fetched the relevant packages, grafted a few, built a profile and dropped me into a working shell)
