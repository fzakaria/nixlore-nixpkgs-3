From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron*: refactor 4+ to common expression, add 7 and 8, updates
Date: Tue, 04 Feb 2020 04:56:42 +0000
Message-ID: <79192.c581742908@nixpkgs.nixlore.dev>
In-Reply-To: <79192@nixpkgs.nixlore.dev>
References: <79192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79192#issuecomment-581742908
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a follow-up PR?
> 
> I'm not sure I'm up to quality-control/testing everything using electron (which currently defaults to 4, unsupported)-- especially since apparently moving away from 3 broke things folks care about-- hence packaging it too (and likely why we have multiple versions packaged anyway?).
> 
> Also, added electron_8! grin

Ugh, I did forget about this. I've handled the prior electron updates, it's a bit of a pain having to test the consumers per upgrades/seeing what electron versions they should be using. Yep, we have that as a followup.
