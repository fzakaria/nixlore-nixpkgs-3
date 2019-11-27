From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: fix build
Date: Wed, 27 Nov 2019 13:06:40 +0000
Message-ID: <74325.c559079641@nixpkgs.nixlore.dev>
In-Reply-To: <74325@nixpkgs.nixlore.dev>
References: <74325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74325#issuecomment-559079641
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw #74322 using `fetchpatch` to include a commit from a PR.
Are such commits persistent? Will they stay even if the PR gets rejected or amended?

I will switch this PR to `fetchpatch` if they are.
