From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.51.0.72 -> 8.54.0.85
Date: Sun, 17 Nov 2019 10:45:44 +0000
Message-ID: <72850.c554733505@nixpkgs.nixlore.dev>
In-Reply-To: <72850@nixpkgs.nixlore.dev>
References: <72850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72850#issuecomment-554733505
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could be a candidate for backporting to 19.09, as currently this seems broken. I think in such a case a version upgrade of such a leaf package is probably legitimate for the stable release.
