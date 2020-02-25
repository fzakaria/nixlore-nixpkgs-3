From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: move the crt to fullchain.pem
Date: Tue, 25 Feb 2020 23:46:10 +0000
Message-ID: <80861.r364532131@nixpkgs.nixlore.dev>
In-Reply-To: <80861@nixpkgs.nixlore.dev>
References: <80861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80861#pullrequestreview-364532131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the problem for me as well. Also verified that the code indeed is correct, all of `cert.pem`, `fullchain.pem` and `full.pem` had the issuer certificate twice before this change.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
