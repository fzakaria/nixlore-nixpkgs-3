From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Tue, 09 Jul 2019 06:41:25 +0000
Message-ID: <45105.c509510971@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-509510971
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 I've started to think that this isn't actually a good approach, and patching the `NEEDED` entries may be better. I'm still unsure though.
