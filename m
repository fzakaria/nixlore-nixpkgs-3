From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Tue, 19 Mar 2019 10:12:23 +0000
Message-ID: <19045.c474283776@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-474283776
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to sum up required build time in `rebuild-amount.sh`, but stumbled on this - https://github.com/NixOS/hydra/issues/642

but even then, it is not clear how much built-time is too much. This depends on number of cores in build farm, right?
