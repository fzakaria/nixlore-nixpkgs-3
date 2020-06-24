From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman refactor
Date: Wed, 24 Jun 2020 19:44:46 +0000
Message-ID: <86177.c649030663@nixpkgs.nixlore.dev>
In-Reply-To: <86177@nixpkgs.nixlore.dev>
References: <86177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86177#issuecomment-649030663
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you're suggesting is to have an option that enables adding the three necessary postfix options (as in https://github.com/NixOS/nixpkgs/pull/86177#pullrequestreview-401703859) as opposed to doing it unconditionally or not doing it at all? Yes, I think that makes sense :)
