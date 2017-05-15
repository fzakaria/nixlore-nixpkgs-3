From: "viniciuscr" <viniciuscr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nix-env -qa on systems without 'less' command returns error
Date: Mon, 15 May 2017 12:45:00 +0000
Message-ID: <25799.c301463755@nixpkgs.nixlore.dev>
In-Reply-To: <25799@nixpkgs.nixlore.dev>
References: <25799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25799#issuecomment-301463755
X-GitHub-Login: viniciuscr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>$ echo $PAGER
/usr/bin/less

I set `PAGER=less` and now it works!
Sorry, I didn't know about the $PAGER
