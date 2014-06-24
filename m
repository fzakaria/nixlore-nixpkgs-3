From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Tue, 24 Jun 2014 20:21:53 +0000
Message-ID: <3053.c47025425@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47025425
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just do not understand what `-a` means there. From [Bash manual](http://www.gnu.org/software/bash/manual/html_node/Bash-Conditional-Expressions.html), `-a` gives true if a file exists, but what does it mean in   -z "$dontUseCmakeConfigure" -a ! -v configurePhase?
Even if it is okay by some reason, isn't it better with more transparent expression (assuming my interpretation as `&&` is correct)?
