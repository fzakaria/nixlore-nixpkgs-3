From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Thu, 16 Feb 2017 23:10:14 +0000
Message-ID: <22357.c280493914@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-280493914
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retargeting for after 17.03 as too much stuff is breaking and not easily fixable due to openssl being propagated sometimes and stuff (PHP) trying to link to both versions due to dependencies.

I'll merge the version bumps to staging.
