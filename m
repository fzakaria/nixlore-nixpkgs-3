From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix bignums and equations
Date: Tue, 04 Jun 2019 08:41:26 +0000
Message-ID: <61948.c498579403@nixpkgs.nixlore.dev>
In-Reply-To: <61948@nixpkgs.nixlore.dev>
References: <61948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61948#issuecomment-498579403
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vbgl what is the policy for this? should we
-  revert equation to an older version?
- or create a new attribute for the old version and use it in the now-broken package
- or mark the package as broken?
- or another solution?
