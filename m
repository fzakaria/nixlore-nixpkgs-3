From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: http-based fetchgit url
Date: Tue, 07 Apr 2015 10:09:11 +0000
Message-ID: <7206.c90495283@nixpkgs.nixlore.dev>
In-Reply-To: <7206@nixpkgs.nixlore.dev>
References: <7206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7206#issuecomment-90495283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More general note: we use fetchgit quite a lot; if it supported a scheme alike to `mirror://`, we might have multiple ways defined easily, at least for the big services (github, freedesktop, etc.). I suspect `git://` is normally more efficient than `http(s)://` for large repos.
