From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 14:55:27 +0000
Message-ID: <40826.c411786770@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411786770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, we can fix biber in staging-next, I'm okay with that. But please try to keep an eye on it.

However, we should either remove the biber bump from this PR or use version 2.10 as that's the one appropriate for our version of texlive. I'm not sure if a newer one will work.
