From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 2.5.1 -> 2.5.2
Date: Mon, 08 Apr 2019 21:43:40 +0000
Message-ID: <58756.c481019690@nixpkgs.nixlore.dev>
In-Reply-To: <58756@nixpkgs.nixlore.dev>
References: <58756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58756#issuecomment-481019690
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure (dependency openblas) should be fixed now:
@GrahamcOfBorg build postgresqlPackages.postgis
