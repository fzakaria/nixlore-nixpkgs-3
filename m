From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HTTPS urls
Date: Mon, 22 Apr 2019 17:36:30 +0000
Message-ID: <60010.r229159578@nixpkgs.nixlore.dev>
In-Reply-To: <60010@nixpkgs.nixlore.dev>
References: <60010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60010#pullrequestreview-229159578
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Moving fetchurl to https is not as important because we have hashes to ensure integrity, but it also doesn't hurt.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
