From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 16 Jun 2020 23:16:43 +0000
Message-ID: <82264.c645058501@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-645058501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also please document it?

Adding something like `Can be disabled by passing `dontAddMesonBuildType = true;`.` to https://github.com/NixOS/nixpkgs/blob/3f61850c410602d1f80f947ab78e38335f1a215d/doc/stdenv/stdenv.xml#L2140-L2141 should work.
