From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 12:18:36 +0000
Message-ID: <9656.c137720396@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137720396
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, that is possible, of course. I don't know much about OOM and how to configure it, so I wouldn't know. Still, it's a valid stance to say -- as the author of `slock`: _I don't worry about that, configure your system appropriately yourself._ I find the stance the author of slock did take valid, too, though. It's nice that `slock` tries to prevent you from falling into that trap.
