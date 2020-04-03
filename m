From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.03] mariadb: backport updates
Date: Fri, 03 Apr 2020 12:54:31 +0000
Message-ID: <84164.c608417181@nixpkgs.nixlore.dev>
In-Reply-To: <84164@nixpkgs.nixlore.dev>
References: <84164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84164#issuecomment-608417181
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did that now, also had to manually add the

> (cherry picked from commit …)

line usually created from the `git cherry-pick` `-x` parameter.

Pleas remember to always to backport cherrypicks with this parameter.
