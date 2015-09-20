From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Sun, 20 Sep 2015 01:36:38 +0000
Message-ID: <9905.c141724397@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141724397
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to use `-o zfsutil` on my system with `mountpoint=legacy`, which should be noted was not required before.
