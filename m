From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.7.3 -> 1.7.5
Date: Sat, 30 Mar 2019 13:11:20 +0000
Message-ID: <58577.c478244418@nixpkgs.nixlore.dev>
In-Reply-To: <58577@nixpkgs.nixlore.dev>
References: <58577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58577#issuecomment-478244418
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgres and mysql-backed tests succeed, sqlite does not, but this appears to be an error with the build that was already present before this change. Merging.
