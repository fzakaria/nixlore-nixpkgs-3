From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix #16292
Date: Thu, 23 Jun 2016 12:10:50 +0000
Message-ID: <16399.c228030992@nixpkgs.nixlore.dev>
In-Reply-To: <16399@nixpkgs.nixlore.dev>
References: <16399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16399#issuecomment-228030992
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so replacing maybe the wrong solution, but it's still an issue that GDK_PIXBUF_MODULE_FILE can only be one file. How about using --set instead of --prefix? I pushed over the branch, but I don't think I can reopen the pull request.
