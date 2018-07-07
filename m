From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Sat, 07 Jul 2018 09:22:45 +0000
Message-ID: <43070.r135199008@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#pullrequestreview-135199008
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be *far* simpler to clean out all undesirable package config files from the generated `package.conf.d` directory so that only those mentioned in `setup-depends` actually show up in there?
