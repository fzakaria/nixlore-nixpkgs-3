From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuppes: mark as broken
Date: Fri, 28 Aug 2015 18:49:56 +0000
Message-ID: <9497.c135858872@nixpkgs.nixlore.dev>
In-Reply-To: <9497@nixpkgs.nixlore.dev>
References: <9497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9497#issuecomment-135858872
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

The problem is that `fuppes` relies on an old version of `ffmpeg` which broke it when it got updated years ago.  I tried to make a patch to update `fuppes`, but the API changed dramatically and this project sounds like dead now. (no upstream updates since 2010 [1])

If you were to use it, I'll suggest to use `minidlna`, the only sad thing is that `minidlna` does not support rewritting media on the fly.

[1] http://sourceforge.net/projects/fuppes/files/fuppes/
