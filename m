From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matomo: backport module fix (19.09)
Date: Mon, 18 Nov 2019 17:46:09 +0000
Message-ID: <73692.r318513587@nixpkgs.nixlore.dev>
In-Reply-To: <73692@nixpkgs.nixlore.dev>
References: <73692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73692#pullrequestreview-318513587
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!
Yes, we should have a 3.12-stable PR soon which will be backported to nixos-19.09 due to (minor) security issues, so matomo-beta is not needed on nixos-19.09. In case 3.13 is not security critical, it might make sense to backport the multi-version infrastructure and offer nixos-19.09 user the manual upgrade to 3.13, but we'll see how that will play out.

Reviewed-by: florianjacob <florianjacob@users.noreply.github.com>
