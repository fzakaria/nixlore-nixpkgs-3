From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc can fail to find header files (and libraries?) when building packages
Date: Tue, 07 Jul 2015 12:56:56 +0000
Message-ID: <8676.c119195523@nixpkgs.nixlore.dev>
In-Reply-To: <8676@nixpkgs.nixlore.dev>
References: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676#issuecomment-119195523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking, according to POSIX, paths starting with two slashes are not equivalent to one slash. So build scripts that use `//tmp` should probably be fixed anyway.
