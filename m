From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-podcasts: 25.3 -> 26.0
Date: Sun, 20 Dec 2026 00:56:16 +0000
Message-ID: <604619.r6427427409@nixpkgs.nixlore.dev>
In-Reply-To: <604619@nixpkgs.nixlore.dev>
References: <604619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604619#pullrequestreview-6427427409
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220005616.cJ11l_GqRl0eeMg29IJggCnn5eNALx27hXpypvJYV6o@z>

I'm not super happy about this pulling in a pretty old vendored aws-lc: https://gitlab.gnome.org/World/podcasts/-/blob/26.0/Cargo.lock?ref_type=tags#L340 (that's new with version 26.0). FWICT, the aws-lc version used there is old enough that we cannot devendor it via https://github.com/NixOS/nixpkgs/pull/537108.

Otherwise LGTM
