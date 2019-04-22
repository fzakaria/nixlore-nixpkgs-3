From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Backport perl: add .withPackages #59215 #60028
Date: Mon, 22 Apr 2019 21:18:32 +0000
Message-ID: <60037.r229254814@nixpkgs.nixlore.dev>
In-Reply-To: <60037@nixpkgs.nixlore.dev>
References: <60037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60037#pullrequestreview-229254814
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After adding the missing `self = perldevel;` reference @volth mentioned, building my system against this branch, and then testing a few select perl scripts against an `environment.systemPackages = [ perl.withPackages... ];` (both `perl` and `perldevel`), I feel pretty good that this is working as expected without any obvious regressions.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
