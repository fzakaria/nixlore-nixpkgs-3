From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchvision: 0.2.1 -> 0.6.0
Date: Sun, 10 May 2020 16:02:49 +0000
Message-ID: <82000.c626349919@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000#issuecomment-626349919
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped 0.6.0 bump, since it needs torch 1.5.x.

As for the failure, the wheel seems to have a pinned version of 1.4.0, which fails since ours is 1.4.1. As for changing the wheel contents, I'm not sure how to do that.
