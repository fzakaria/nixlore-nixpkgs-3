From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Tue, 14 Feb 2017 09:16:08 +0000
Message-ID: <22497.c279650787@nixpkgs.nixlore.dev>
In-Reply-To: <22497@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#issuecomment-279650787
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  I agree, its nice with tests. I'll change it to be github-based later today.

My reasoning to choose pypi was that its the same store/mirror as what `pip` uses. Therefore, if anyone had a problem with this nix package, they wouldnt have to speculate on differences between github-version and pypi version of vim-vint.
