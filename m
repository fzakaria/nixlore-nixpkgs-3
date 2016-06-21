From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: $GDK_PIXBUF_MODULE_FILE can only be one file
Date: Tue, 21 Jun 2016 19:09:13 +0000
Message-ID: <16292.c227540659@nixpkgs.nixlore.dev>
In-Reply-To: <16292@nixpkgs.nixlore.dev>
References: <16292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16292#issuecomment-227540659
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so replacing maybe the wrong solution, but it's still an issue that GDK_PIXBUF_MODULE_FILE can only be one file. How about using --set instead of --prefix? I pushed over the branch, but I don't think I can reopen the pull request.
