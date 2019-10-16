From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.google_cloud_storage: propagate setuptools
Date: Wed, 16 Oct 2019 15:13:01 +0000
Message-ID: <70900.c542750609@nixpkgs.nixlore.dev>
In-Reply-To: <70900@nixpkgs.nixlore.dev>
References: <70900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70900#issuecomment-542750609
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a pity there are so more many packages that use `pkg_resources` than I initially expected. At this point I am actually considering just adding `setuptools` again (on stable).

Next couple of days I'll be occupied with https://github.com/NixOS/nixpkgs/pull/71222. After that, could run a run with the proposed hook.
