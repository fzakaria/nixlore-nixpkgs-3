From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 3.4.6 -> 3.4.8
Date: Thu, 31 Jan 2019 23:07:50 +0000
Message-ID: <54933.c459541666@nixpkgs.nixlore.dev>
In-Reply-To: <54933@nixpkgs.nixlore.dev>
References: <54933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54933#issuecomment-459541666
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I've been trying to run `nix-build nixos/tests/redmine.nix` locally and it fails (both before and after the change on both release-18.09 and master). Could you open a PR for the backport (done with `git cherry-pick -x`) so that ofborg could run against it?
