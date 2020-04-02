From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: update build configuration.
Date: Thu, 02 Apr 2020 21:58:25 +0000
Message-ID: <84087.c608112787@nixpkgs.nixlore.dev>
In-Reply-To: <84087@nixpkgs.nixlore.dev>
References: <84087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84087#issuecomment-608112787
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin this doesn't seem to apply cleanly on 20.03, even not when I `git cherry-pick -x 4b8d66aa7266ab55f08d53271df36832d9c055d2` before. Can you prepare a PR targetet against 20.03 [cherry-picking these commits](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches)?
