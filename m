From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: danjgo-admin fails with "ModuleNotFoundError: No module named 'pkg_resources'"
Date: Wed, 11 Sep 2019 08:59:27 +0000
Message-ID: <68479.c530289643@nixpkgs.nixlore.dev>
In-Reply-To: <68479@nixpkgs.nixlore.dev>
References: <68479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68479#issuecomment-530289643
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect`, the commit that broke this build is f7e28bf5d8181926e600a222cb70180519d09726 by @FRidh.
