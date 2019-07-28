From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: wrapQtAppsHook, add xrandr for lwjgl 2.9.2
Date: Sun, 28 Jul 2019 21:09:05 +0000
Message-ID: <65486.c515795355@nixpkgs.nixlore.dev>
In-Reply-To: <65486@nixpkgs.nixlore.dev>
References: <65486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65486#issuecomment-515795355
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave: 

Thanks for your first contribution!

Overall, a good contribution :+1:, the only thing that I would have liked seen done differently (but still acceptable this way) is to have two commits, one for the fix for wrapping, and one for the xrandr fix. Only something to keep in for your next contribution*s* :).

* * *

@petabyteboy you're right that those files should be somewhere else. Though yeah, that's not this PR's business. Though it does add one small hack to make the wrap hook pass.
