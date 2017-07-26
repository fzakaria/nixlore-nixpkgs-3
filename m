From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-receiver: 13.4.0 -> 13.6.0
Date: Wed, 26 Jul 2017 22:45:10 +0000
Message-ID: <27664.c318204470@nixpkgs.nixlore.dev>
In-Reply-To: <27664@nixpkgs.nixlore.dev>
References: <27664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27664#issuecomment-318204470
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had high hopes but unfortunately, I have the same error with 13.6.0 as I did with 13.5.0: https://discussions.citrix.com/topic/385459-ssl-error-with-135-works-with-134/?p=1977735

If people feel strongly about upgrading, we can refactor things a bit to be able to pass version by argument to give people the option to select. If we do that, my preference would be to keep 13.4.0 as the default because I suspect a lot of people will hit the same issue as me and it's a really obscure bug.
