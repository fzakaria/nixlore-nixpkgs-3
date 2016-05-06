From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Fri, 06 May 2016 09:31:36 +0000
Message-ID: <15262.c217396739@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-217396739
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense @ocharles. So now 2 questions come to mind:

1) is there a proper NixOS way to set up the symlink in `/lib64` ?
2) or should we instead compile and package `heroku-cli` the NixWay so we can fix the interpreter properly?
