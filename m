From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdImage: use findmnt to get root device when resizing
Date: Fri, 20 Sep 2019 21:27:45 +0000
Message-ID: <58059.r291404443@nixpkgs.nixlore.dev>
In-Reply-To: <58059@nixpkgs.nixlore.dev>
References: <58059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58059#pullrequestreview-291404443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `/dev/disk` symlinks indeed are only available once `udev` is started which could take a bit of time. This sounds like a reasonable change, I'll merge.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
