From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 98 -> 99
Date: Wed, 18 Jul 2018 21:40:44 +0000
Message-ID: <43769.c406083123@nixpkgs.nixlore.dev>
In-Reply-To: <43769@nixpkgs.nixlore.dev>
References: <43769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43769#issuecomment-406083123
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does pkgs/tools/misc/diffoscope/list-tools.sh list new things to be added as tools?

D'oh i forgot about that.  Was using the resulting tool's "--list-tools".

And.. nope! Same before/after! :)

EDIT: and if I revert the "add lz4" commit, it appears in the output, so looks good! :)
