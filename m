From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Sun, 10 Jul 2016 05:15:18 +0000
Message-ID: <16832.c231571300@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-231571300
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one thing to note is that I can't get this thing to work unless I revert 94627e65. I'm getting

terraria.service: Failed at step EXEC spawning /nix/store/ccwrzgdj1f0mqhh3cgkb4mpml81igwyi-tmux-2.2/bin/tmux: No such file or directory

Anyone know what's going on there? @aneeshusa ?
