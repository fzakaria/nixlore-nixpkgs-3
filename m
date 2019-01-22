From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: unbreak w/musl via upstream commits
Date: Tue, 22 Jan 2019 19:27:47 +0000
Message-ID: <54464.c456530659@nixpkgs.nixlore.dev>
In-Reply-To: <54464@nixpkgs.nixlore.dev>
References: <54464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54464#issuecomment-456530659
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hope we won't need many iterations to make binutils usable.  Otherwise I can't really see why switching _the default_ version.  Have you considered taking the whole 2.31 maintenance branch [they have in git](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=shortlog;h=refs/heads/binutils-2_31-branch)?
