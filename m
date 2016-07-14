From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: support force-creating all directories and symlinking only files
Date: Thu, 14 Jul 2016 11:21:20 +0000
Message-ID: <4621.c232637676@nixpkgs.nixlore.dev>
In-Reply-To: <4621@nixpkgs.nixlore.dev>
References: <4621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4621#issuecomment-232637676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we also have `symlinkJoin` function which is a thin wrapper around the `lndir` command.
