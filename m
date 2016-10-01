From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 01 Oct 2016 16:59:13 +0000
Message-ID: <19047.c250923446@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250923446
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan No problem even if these were doubts ~_^. From `unshare(2)` man page:

> CLONE_NEWUSER requires that the calling process is not threaded; specifying CLONE_NEWUSER automatically implies CLONE_THREAD.
