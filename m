From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake is out of date
Date: Tue, 22 May 2018 23:26:12 +0000
Message-ID: <40751.c391172467@nixpkgs.nixlore.dev>
In-Reply-To: <40751@nixpkgs.nixlore.dev>
References: <40751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40751#issuecomment-391172467
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged it into `staging` rather than `master` because it causes ~1,000 rebuilds, so if it was merged into `master` it would block the unstable channel from updating. After `staging` rebuilds, I will merge it into `master` and then after a small rebuild, it will appear automatically in the unstable channel. This process could take a week if there are many other changes queued in `staging`, or a few days otherwise.
