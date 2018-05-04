From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Fri, 04 May 2018 12:13:16 +0000
Message-ID: <32435.c386582639@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-386582639
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko is there any progress on this? what blocks switching the default to a `wow`-build? or just add a wine{,-staging,-unstable}-wow package to `all-packages.nix` until it can be the default? 

@jokogr  i've used this, but rebuild wine twice for a `wow`-build locally is time consuming. i believe it should be coming from the mirrors when there are more than a few people using/requesting it.
