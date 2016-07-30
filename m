From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorgserver / modesetting DDX built without Glamor support
Date: Sat, 30 Jul 2016 15:13:42 +0000
Message-ID: <17327.c236370450@nixpkgs.nixlore.dev>
In-Reply-To: <17327@nixpkgs.nixlore.dev>
References: <17327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17327#issuecomment-236370450
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modesetting driver now has glamor support on the master branch.  The only issue I had was that scrolling became unbearably slow in chromium, but this was fixed by setting the "Override software rendering list" flag.
