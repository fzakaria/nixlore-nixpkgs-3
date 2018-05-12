From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sasmodels: fix build
Date: Sat, 12 May 2018 20:48:29 +0000
Message-ID: <40381.c388581912@nixpkgs.nixlore.dev>
In-Reply-To: <40381@nixpkgs.nixlore.dev>
References: <40381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40381#issuecomment-388581912
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting... I just pinned `sasview` against the release's revision (https://github.com/SasView/sasview/commit/d9089328dec4c154a6bac2735e52b5e6fb3c8af2) and it breaks the test suite locally.

I'm currently working on a fix, however I'm not sure what to think of that. At least in case of any further breakage we should perform some deeper investigation to see what happens in their release process.

Pinging @rprospero as he packaged the software two months ago - do you know anything about the recent issues?
