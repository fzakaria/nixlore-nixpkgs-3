From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] C-ares: Fix for CVE-2017-1000381
Date: Sat, 22 Jul 2017 19:28:18 +0000
Message-ID: <27558.c317205240@nixpkgs.nixlore.dev>
In-Reply-To: <27558@nixpkgs.nixlore.dev>
References: <27558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27558#issuecomment-317205240
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've always skipped staging for mass-rebuild inducing security patches when the issue is scored medium-or-above, especially when access complexity is low / no user interaction is needed. I'd be happy to reevaluate this personal policy (or maybe even document it somewhere other than right here :P) if you believe I shouldn't do that.
