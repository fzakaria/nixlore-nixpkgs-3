From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ungoogled-chromium: init at 70.0.3538.110-1
Date: Tue, 13 Aug 2019 10:50:34 +0000
Message-ID: <51266.c520786386@nixpkgs.nixlore.dev>
In-Reply-To: <51266@nixpkgs.nixlore.dev>
References: <51266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51266#issuecomment-520786386
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut the problem with the approach in this PR is the chromium binary being downloaded from a third party source, which prevents it from being the approach suitable to be included in core Nix packages. This binary approach could be placed in NUR, however.
