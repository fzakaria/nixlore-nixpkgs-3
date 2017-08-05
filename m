From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 01:26:33 +0000
Message-ID: <27935.c320384418@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320384418
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for the kernel config, I merged what we used to have which what you have. It should be relatively sane.
Don't worry about the mess I am making with the common config, I have a re-org PR for that incoming; that file has been bugging me for a while.

- Kernel builds
- Test passes
