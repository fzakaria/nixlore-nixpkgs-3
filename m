From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Align attrname with pkgname of some packages
Date: Mon, 27 Feb 2017 11:23:22 +0000
Message-ID: <23232.c282694638@nixpkgs.nixlore.dev>
In-Reply-To: <23232@nixpkgs.nixlore.dev>
References: <23232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23232#issuecomment-282694638
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dont the package-level overrides break peoples code in case of using the old name for a inherit in the parameters (as now the parameter name uses the new name)
