From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.3.13 -> 2.4.0
Date: Tue, 24 Mar 2020 20:13:12 +0000
Message-ID: <83280.c603480621@nixpkgs.nixlore.dev>
In-Reply-To: <83280@nixpkgs.nixlore.dev>
References: <83280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83280#issuecomment-603480621
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we can start a convention to put some keyword to commit message, which can warrant users about incoming breaking changes.

I feel that this PR doesn't contain breaking changes in the traditional sense. It's more like, users need to be aware that action will be required.

It might have been good if the PR's description had a "Reviewer's Note: ..." or similar, just to double make sure they are aware of the need to re-auth, and maybe mention that it's easy to reset back to previous auth with another `--logout` once back on the current version.

However, I don't think there's any way of letting true end users know about the requirement to re-auth other than in the release notes is there?
