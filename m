From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 2018-11-04 -> 4.0.10
Date: Wed, 28 Nov 2018 01:58:53 +0000
Message-ID: <51105.c442289494@nixpkgs.nixlore.dev>
In-Reply-To: <51105@nixpkgs.nixlore.dev>
References: <51105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51105#issuecomment-442289494
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually nevermind, I've cherry-picked your commit to both `staging-next` and `release-18.09`. But next time it'd be convenient if the PR was done against `staging-next` for security fixes (`staging` is for regular mass-rebuilds) with a PR including a backport to `release-18.09` using `git cherry-pick -x`.

Anyway, thank you for your reactivity in handling this update!

Cherry-pick commits: ac3b358a8ccb42bc116dd08366aa5ab3f252c42b and 6ea49f6f8630eab8824daf3542d11fafcbcd525c.
