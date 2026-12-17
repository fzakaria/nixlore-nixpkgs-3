From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Thu, 17 Dec 2026 21:09:23 +0000
Message-ID: <498938.c7821040678@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-7821040678
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can give it a try, but this looks less straight forward than the buildEnv one at first glance. For testing this I would want to try going backwards again (slowly disable), but that'd require the ability to individually disable sa/sd.

I'll see if I can come up with something better than building everything with ca by default and report back. I'm somewhat busy though, so proper results may take until after the holidays.
