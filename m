From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.46.1 -> 0.47.1
Date: Thu, 09 Aug 2018 12:10:26 +0000
Message-ID: <44748.c411735678@nixpkgs.nixlore.dev>
In-Reply-To: <44748@nixpkgs.nixlore.dev>
References: <44748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44748#issuecomment-411735678
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the breakage is subtle enough to not be always caught/fatal... see linked issue.

That hurt to debug, let's be careful before upgrading this. Although hopefully that can be done soon.
