From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-new: fix wrong xdvi md5.run
Date: Sun, 07 Aug 2016 08:12:06 +0000
Message-ID: <17347.c238069875@nixpkgs.nixlore.dev>
In-Reply-To: <17347@nixpkgs.nixlore.dev>
References: <17347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17347#issuecomment-238069875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes me wonder what the cause is of the hash change.

Upstream changes even archived files in-place; long thread: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-207384934

More thorough solution WIP: #16391.

Some updates of individual packages introduced problems, but that seems less likely in xdvi case.
