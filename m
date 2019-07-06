From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Sat, 06 Jul 2019 11:25:10 +0000
Message-ID: <59981.c508918354@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#issuecomment-508918354
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cowboyd/libv8/issues/279#issuecomment-508918047 makes a good point. Even if we did implement a depot_tools fetcher, the sha256 would change for every architecture because the tool doesn't download the same dependency set :/
