From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Thu, 05 Jul 2018 17:27:12 +0000
Message-ID: <32435.c402795856@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-402795856
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step one is merged, good job @gnidorah!

@yegortimoshenko i can live with the default being 32bit, until there is evidence for a wow-build being significantly better/worse. but until there is a consensus, we should keep this issue open.

@yegortimoshenko @gnidorah after looking at this again, would it make sense to let `winetricks` also depend on `config.wine.release` and `config.wine.build`, so people using a non-default wine only depend on one version?
