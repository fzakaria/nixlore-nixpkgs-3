From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 28 Apr 2020 16:32:05 +0000
Message-ID: <85810.c620717573@nixpkgs.nixlore.dev>
In-Reply-To: <85810@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#issuecomment-620717573
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

Since your commits are quite complex, i would recommend using `git rebase -i`, but there should roughly be a commit per package, and 1 for adding yourself as a maintainer
