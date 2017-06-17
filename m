From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Sat, 17 Jun 2017 11:57:00 +0000
Message-ID: <26546.c309210775@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-309210775
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.. bugzilla requires the configure script to be ran by somebody in `wwwrun` group, but `nixbld` user is not in that group, how can i add it to group?
UPD: Also, now bugzilla can't find perl modules in other nix storages, because PERL5LIB seem to reset. Group problem still unresolved
