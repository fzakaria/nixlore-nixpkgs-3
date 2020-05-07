From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: build package with go 1.13
Date: Thu, 07 May 2020 21:28:52 +0000
Message-ID: <87115.c625507108@nixpkgs.nixlore.dev>
In-Reply-To: <87115@nixpkgs.nixlore.dev>
References: <87115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87115#issuecomment-625507108
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems fine for now, but Gitea 1.12 will be released relatively soon - when updating that, this workaround could be removed.

Well, I'm not sure whether we want to backport Gitea 1.12 and if not, we have to fix this for 1.11 for 20.03 at least. Also, when patching this, the build would fail if the patch doesn't apply anymore (e.g. after an update), right?

@florianjacob does it sound ok to you to only apply the patch which fixes the issue?
