From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Tue, 17 Dec 2019 18:52:29 +0000
Message-ID: <75810.r333493209@nixpkgs.nixlore.dev>
In-Reply-To: <75810@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810#pullrequestreview-333493209
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On principle, this is great. I always wished that the outputs weren't compressed since it creates so much churn in the nix store and is not really necessary when using skopeo.

This needs a bit more testing to make sure that it works.
