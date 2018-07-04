From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Wed, 04 Jul 2018 02:05:15 +0000
Message-ID: <42771.c402341570@nixpkgs.nixlore.dev>
In-Reply-To: <42771@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771#issuecomment-402341570
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, @ryantm probably parses it another language. This PR is well intentioned and almost complete, but the exact set of attributes that should be passed through is not obvious (should there be `passthru.github.owner = "";`, or `passthru = { type = "github"; owner = ""; };`?), and if @ryantm does not really need it, then we don't have to decide this.
