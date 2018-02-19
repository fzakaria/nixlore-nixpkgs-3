From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: fails to launch containers
Date: Mon, 19 Feb 2018 13:49:01 +0000
Message-ID: <25280.c366698004@nixpkgs.nixlore.dev>
In-Reply-To: <25280@nixpkgs.nixlore.dev>
References: <25280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-366698004
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now https://github.com/NixOS/nixpkgs/pull/34803 has been merged, I believe all you need to do to get lxd up and running is to enable lxd in configuration.nix, `lxd init`, and `lxc profile set default raw.lxc lxc.aa_allow_incomplete=1` AFAIK (would love if someone can confirm this).
