From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Thu, 05 Jul 2018 14:05:01 +0000
Message-ID: <43021.c402733152@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-402733152
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also-- I've tried this setting a number of times when investigating other instances where the MAX_HEAP_SECTS (or whatever :3) error is printed... but it never seemed to actually fix the problem I was encountering?

I'm not super confident I'm remembering the details right (I can dig up my notes if that'd be useful),
but mostly I just wanted to ask/check: does this actually improve or fix something for you/others?
(and if it does and it can be reproduced, can this be shared? :D)

Thanks!
