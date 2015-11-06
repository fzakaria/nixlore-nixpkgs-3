From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox 42 and 38.4.0, NSPR 4.10.10, NSS 3.20.1 (cherry-pick to release-15.09)
Date: Fri, 06 Nov 2015 07:33:36 +0000
Message-ID: <10838.c154335233@nixpkgs.nixlore.dev>
In-Reply-To: <10838@nixpkgs.nixlore.dev>
References: <10838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10838#issuecomment-154335233
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 42 and Firefox ESR work with this PR. I will merge.

I think the Travis failure is unrelated. I see `curl: (22) The requested URL returned error: 410 Gone` toward the end of the (27322-line) log, but it's hard to tell which expression that relates to.
