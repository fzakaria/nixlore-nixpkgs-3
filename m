From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigsegv tests fail with recent kernels
Date: Thu, 05 Feb 2015 15:52:12 +0000
Message-ID: <6028.c73069302@nixpkgs.nixlore.dev>
In-Reply-To: <6028@nixpkgs.nixlore.dev>
References: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028#issuecomment-73069302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch isn't necessary as soon as next stable kernel is out:
https://lkml.org/lkml/2015/2/3/856

seems to be just around the corner:
https://lkml.org/lkml/2015/2/3/861
