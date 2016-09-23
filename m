From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: example value for fileSystems is incorrect
Date: Fri, 23 Sep 2016 10:44:54 +0000
Message-ID: <18865.c249159951@nixpkgs.nixlore.dev>
In-Reply-To: <18865@nixpkgs.nixlore.dev>
References: <18865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18865#issuecomment-249159951
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example value is OK, just look at https://github.com/NixOS/nixpkgs/blob/release-16.03/nixos/modules/tasks/filesystems.nix#L115

You should better report issue to https://github.com/NixOS/nixos-homepage . I've noticed that option generation changed some weeks ago, now examples are oneliners... I don't know who to ping, maybe @domenkozar @edolstra ?
