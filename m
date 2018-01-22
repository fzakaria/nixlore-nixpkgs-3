From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-stable: 2.0.3 -> 3.0
Date: Mon, 22 Jan 2018 21:10:38 +0000
Message-ID: <34031.c359565857@nixpkgs.nixlore.dev>
In-Reply-To: <34031@nixpkgs.nixlore.dev>
References: <34031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34031#issuecomment-359565857
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth i'd update wine unstable to match stable, but leave staging as it is atm. or did i miss something (again)
**EDIT**: i'd rather not touch wine unstable yet, as the wine staging logic (in staging.nix) is depending on wine staging and wine unstable having the same version.
