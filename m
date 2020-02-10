From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Mon, 10 Feb 2020 00:19:06 +0000
Message-ID: <72060.c583912497@nixpkgs.nixlore.dev>
In-Reply-To: <72060@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#issuecomment-583912497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty to improve the options a bit:
- I replaced `null` as the default value with whatever upstream uses. Not having a default value was very confusing when trying to use this, should I set the option or not? What value is used if I don't? Where can I find the default then? Upstream's defaults shouldn't drastically over time, so I don't think it's a problem to incorporate them here.
- For free-form settings I added links to upstream to know what can be set there.
- Some other minor changes

With these changes this looks good to me, are they also fine with you @lopsided98?
