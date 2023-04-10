From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 10 Apr 2023 10:01:03 +0000
Message-ID: <20649.c1501629665@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-1501629665
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm I was trying out `juliaWithPackages` to use the package `RDatasets` and it fails with the following error:
`Overrides.toml:310:42 error: key already has a value` because there are two entries with same key `20780fe7a8774baffbeecc2f9a7367d4e8162500` and different values.
