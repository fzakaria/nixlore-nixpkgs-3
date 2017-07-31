From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS /etc/hosts improvements
Date: Mon, 31 Jul 2017 18:10:39 +0000
Message-ID: <27804.c319150196@nixpkgs.nixlore.dev>
In-Reply-To: <27804@nixpkgs.nixlore.dev>
References: <27804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27804#issuecomment-319150196
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth: What exactly are you referring to?

**Edit:** Ah, didn't see your comment on the referenced PR. That's the reason why I've added `coercedTo` to the type, so that it's possible to still use the list form instead. Right now the coercion here is rather simplistic and always uses the first element of the list as the canonical hostname.

So if there is some interest in this PR, the idea would be to merge the list form into aliases if a canonical name is already defined.
