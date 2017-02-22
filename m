From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 21:41:25 +0000
Message-ID: <22764.c281813256@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-281813256
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some basic tests and a better example for the manual. Anything else that's missing or should be improved?
@nbp Does the implementation using `modulesPath` look good to you or would you prefer something more like a searchpath for modules.

The question about disabling a single file vs the entire module closure is also still open. I don't really have an opinion about that.
