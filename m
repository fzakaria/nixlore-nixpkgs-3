From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Wed, 29 Jan 2020 00:00:51 +0000
Message-ID: <75868.c579530939@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-579530939
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed down the last good commit to 83a5ad13b74, and earliest building bad commit to 3f4d1a1ea8b. The 19 commits in between don't build. It looks like something went wrong in the [upgrade to gcc9](https://github.com/NixOS/nixpkgs/commit/8f729c0070e).
