From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: Add autoResize assertion
Date: Fri, 22 Mar 2019 10:00:07 +0000
Message-ID: <57751.c475560167@nixpkgs.nixlore.dev>
In-Reply-To: <57751@nixpkgs.nixlore.dev>
References: <57751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57751#issuecomment-475560167
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why you are handling `fs2fs` as well since it seems to me resizing tools are only imported for `ext*` FS: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix#L131
