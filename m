From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Fri, 15 Apr 2016 09:35:42 +0000
Message-ID: <13968.c210384096@nixpkgs.nixlore.dev>
In-Reply-To: <13968@nixpkgs.nixlore.dev>
References: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968#issuecomment-210384096
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build again samba4Full in the master branch patched with this commit and it seems to pass now... Recent updates of Samba might have fixed the issue. 
I'll close the PR and re-open it to trig Travis test again
