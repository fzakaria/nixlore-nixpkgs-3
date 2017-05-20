From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix typo in manual about options without defaults
Date: Sat, 20 May 2017 14:23:49 +0000
Message-ID: <25934.c302876253@nixpkgs.nixlore.dev>
In-Reply-To: <25934@nixpkgs.nixlore.dev>
References: <25934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25934#issuecomment-302876253
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, juxtaposing the manual with the error message makes it clearer why it is worded that way.   Taken on its own, I'm not so sure, though.  Nix is supposed to be non-strict & it's reasonable to expect similar behavior from its module system, so I think the caveat "if x is evaluated/used" is redundant.  I'd say something like "failing to define an option that lacks a default value is an error".  When phrased that way it seems kind of self evident, however, suggesting it could be removed outright ...

Anyway, I don't have strong feelings about this; if you find the manual helpful the way it is, then your clarification of what "use" means seems like an improvement to me.
