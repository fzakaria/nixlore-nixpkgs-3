From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 16:33:34 +0000
Message-ID: <6166.c73540124@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73540124
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not have hydra automatically merge `staging` into `master` once it finishes building a jobset? (with some logic to prevent merging commits that causes massive breakage of course..)
