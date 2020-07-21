From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Tue, 21 Jul 2020 18:48:57 +0000
Message-ID: <79981.c662042193@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-662042193
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple, any plans to renew this backport? I have a package that I'd like to be able to build on both ``release-20.03`` and ``nixpkgs-unstable`` (for my ``nur-packages`` repo), but I understand from this and #79975 that isn't possible. However, it should be possible if this is merged, correct?
