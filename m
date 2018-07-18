From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Wed, 18 Jul 2018 08:04:56 +0000
Message-ID: <43692.r138141998@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#pullrequestreview-138141998
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The Haskell-related bits of the PR look fine to me. :+1: 

The PR as a whole also looks fine to me, i.e. I think it's a good idea to avoid using aliases internally in our files (unless these aliases serve a well-understood purpose).

Reviewed-by: peti <peti@users.noreply.github.com>
