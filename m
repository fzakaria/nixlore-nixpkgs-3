From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: Add autoResize assertion
Date: Fri, 22 Mar 2019 13:09:09 +0000
Message-ID: <57751.c475614548@nixpkgs.nixlore.dev>
In-Reply-To: <57751@nixpkgs.nixlore.dev>
References: <57751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57751#issuecomment-475614548
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confusingly enough, resizing tools are imported for f2fs, but not in stage-1.nix: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/f2fs.nix
