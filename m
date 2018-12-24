From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/make-ext4-fs: more efficient store maker
Date: Mon, 24 Dec 2018 17:43:10 +0000
Message-ID: <52760.r187721231@nixpkgs.nixlore.dev>
In-Reply-To: <52760@nixpkgs.nixlore.dev>
References: <52760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52760#pullrequestreview-187721231
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just verified and it generates working images. Just booted a raspberry pi 3B using an image generated using this patch on top of nixos-unstable.

This is almost approved; let's see if we can get rid of debugfs altogether (see the inline comment).
