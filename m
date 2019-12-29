From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.39.0 -> 1.0.0
Date: Sun, 29 Dec 2019 02:29:14 +0000
Message-ID: <75663.c569467962@nixpkgs.nixlore.dev>
In-Reply-To: <75663@nixpkgs.nixlore.dev>
References: <75663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75663#issuecomment-569467962
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur @flokli we could simply make the hass-nabucasa update part of this PR, also the question is if the pin to 0.39 is really necessary (it is not according to the PR linked).
So there are two choices:
1. update hass-nabucasa to the latest dev release
2. remove the acme version pin with sed in the patchPhase

i would prefer 2
