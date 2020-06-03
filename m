From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using namespaces/capabitilites to sandbox apps
Date: Wed, 03 Jun 2020 14:15:29 +0000
Message-ID: <25775.c638226885@nixpkgs.nixlore.dev>
In-Reply-To: <25775@nixpkgs.nixlore.dev>
References: <25775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25775#issuecomment-638226885
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using `firejail` but mostly I change the `~/.local/share/applications/*.desktop` to inject firejail.

Firejail is good but not perfect imho.
