From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.17.1 -> 2.18.0, round 2
Date: Mon, 25 Jun 2018 16:09:15 +0000
Message-ID: <42575.c400007373@nixpkgs.nixlore.dev>
In-Reply-To: <42575@nixpkgs.nixlore.dev>
References: <42575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42575#issuecomment-400007373
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM -- tried `nix-build -A lollypop.src --check` (might need to run without `--check` first time) with/without the fix from @layus, seems to work with and fails without. \o/
