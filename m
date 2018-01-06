From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Sat, 06 Jan 2018 23:04:52 +0000
Message-ID: <32659.c355784825@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-355784825
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to `rsync` the two cache repos? The two kind mirror providers (see referenced issues) say that if they could `rsync` then they might be able to provide mirroring.

Also is it possible to clone the s3 bucket? The second provider listed below says that they would be able to `rclone` to make a mirror.

1. https://github.com/tuna/issues/issues/323
2. https://github.com/ustclug/mirrorrequest/issues/165
