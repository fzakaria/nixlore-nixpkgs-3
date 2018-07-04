From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Wed, 04 Jul 2018 02:12:36 +0000
Message-ID: <42771.c402342554@nixpkgs.nixlore.dev>
In-Reply-To: <42771@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771#issuecomment-402342554
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One benefit of parsing URLs is that this supports derivations that use `fetchzip` and `fetchgit` directly to fetch from GitHub.
