From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coq 8.7 beta1
Date: Wed, 06 Sep 2017 15:32:25 +0000
Message-ID: <29052.c327522216@nixpkgs.nixlore.dev>
In-Reply-To: <29052@nixpkgs.nixlore.dev>
References: <29052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29052#issuecomment-327522216
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Insider info: initially there was no intention of also distributing the package through this address. There is no commitment that a similar address will continue to work for future releases, whereas the GitHub archive address will continue to work no matter what given that these archives are automatically generated. Thus, I would rather lean towards uniformity.

About `coqPackages_8_7`, yeah I don't know whether it makes sense right now, although a lot of them have already at least a branch which should work with 8.7. Do you think it would be OK to add `coqPackages_8_7` now without real test and fix it piece by piece later?
