From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 14 Aug 2020 15:27:15 +0000
Message-ID: <66366.c674129267@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-674129267
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By patching `pre-commit` to use `-mvenv` instead of `-mvirtualenv` it works fine.

`pre-commit` still does not work, and patching it to use `-mvenv` is probably [not the right solution](https://github.com/pre-commit/pre-commit/pull/1380#issuecomment-607064786). Any other solutions?
