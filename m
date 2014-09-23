From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex loads very slowly when dynamically linked
Date: Tue, 23 Sep 2014 20:39:22 +0000
Message-ID: <4239.c56585968@nixpkgs.nixlore.dev>
In-Reply-To: <4239@nixpkgs.nixlore.dev>
References: <4239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4239#issuecomment-56585968
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the severity of this issue depends on the speed of your machine / hard disk. On my laptop, git annex version responds within a second, which isn't super fast, but the delay is not very noticeable either. Anyway, it might be worthwhile to link this binary statically just to reduce the number of run-time dependencies.
