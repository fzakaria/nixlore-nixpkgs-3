From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use non-official branding by default for Pale Moon
Date: Tue, 13 Mar 2018 17:43:40 +0000
Message-ID: <36917.c372755381@nixpkgs.nixlore.dev>
In-Reply-To: <36917@nixpkgs.nixlore.dev>
References: <36917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36917#issuecomment-372755381
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much I dislike the Pale Moon management and would advise people against using this browser, at this point, removing the package entirely will likely upset even more users.
We should just remove `--enable-official-branding` or better make it optional for users to enable, like we do already for Firefox.
