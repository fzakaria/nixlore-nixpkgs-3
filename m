From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: propagate glib and dbus
Date: Tue, 21 Jan 2020 15:14:30 +0000
Message-ID: <78120.c576727471@nixpkgs.nixlore.dev>
In-Reply-To: <78120@nixpkgs.nixlore.dev>
References: <78120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78120#issuecomment-576727471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to rebase on the merge-base of master and staging, e.g `git fetch upstream; git rebase --onto $(git merge-base upstream/master upstream/staging) HEAD~1`
