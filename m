From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump bundler-head to 1.8.9
Date: Wed, 03 Feb 2016 05:47:18 +0000
Message-ID: <12787.c179025751@nixpkgs.nixlore.dev>
In-Reply-To: <12787@nixpkgs.nixlore.dev>
References: <12787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12787#issuecomment-179025751
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm not entirely sure what the failed check is about, looks like Travis failed the build because it logs too much?)
Alternatively, remove `leaveDotGit = true`. Is it useful for anything other than debugging?
