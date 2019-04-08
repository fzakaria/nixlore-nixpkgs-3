From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.8.0 -> 1.8.1 (SECURITY)
Date: Mon, 08 Apr 2019 04:01:19 +0000
Message-ID: <57884.c480675428@nixpkgs.nixlore.dev>
In-Reply-To: <57884@nixpkgs.nixlore.dev>
References: <57884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57884#issuecomment-480675428
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like either I'm missing the obvious, or this wasn't backported yet?

Should this backport be targetting staging-19.03 or go directly to release-19.03?

I think this, additionally, should be backported to 18.09 due to it being a security update.
