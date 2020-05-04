From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/acme: update documentation
Date: Mon, 04 May 2020 13:00:14 +0000
Message-ID: <86769.c623449021@nixpkgs.nixlore.dev>
In-Reply-To: <86769@nixpkgs.nixlore.dev>
References: <86769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86769#issuecomment-623449021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, I didn't check the `cherry-picked-by` attribute before merging this. 

Please make sure to always `git cherry-pick -x` when backporting to stable, as described in https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches.
