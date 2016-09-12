From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 12 Sep 2016 05:18:20 +0000
Message-ID: <16017.c246252087@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-246252087
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm did you lose all the `fetchFromGitHub` calls in this change? And the `buildFromGitHub` call was quite nice, since the vast majority of Go packages have a ton of nearly identical boilerplate and fetch from github.
