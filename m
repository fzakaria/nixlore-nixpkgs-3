From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Sat, 05 Nov 2016 16:20:01 +0000
Message-ID: <20108.r7316732@nixpkgs.nixlore.dev>
In-Reply-To: <20108@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#pullrequestreview-7316732
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fix the nits, and I would be ok for merging.

The `allowCustomOverrides` attribute is added as argument of the top-level of nixpkgs set computation to compensate from the fact that the stdenv replacement and the stdenvCross do benefit from the overridden configuration provided by the user, as opposed to the bootstrapping stdenv.

Reviewed-by: nbp <nbp@users.noreply.github.com>
