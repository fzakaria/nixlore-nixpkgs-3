From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hss: init at 1.0.1
Date: Sat, 20 May 2017 10:04:25 +0000
Message-ID: <25936.c302863679@nixpkgs.nixlore.dev>
In-Reply-To: <25936@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936#issuecomment-302863679
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, now that I think about it that path should absolutely be replaced. I was a bit tired when I put this together, so I missed that.

What would be the best way to replace that line? I thought about using sed on the output in postInstall, but the path is very long and includes version numbers for ruby. It seems ill advised to do that. What phase would patching that make sense at? I looked around nixpkgs, but didn't find any examples of packages using bundlerEnv doing this kind of replacement.
