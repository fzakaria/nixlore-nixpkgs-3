From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam runtime does not build
Date: Fri, 19 Apr 2019 14:14:33 +0000
Message-ID: <59851.c484908408@nixpkgs.nixlore.dev>
In-Reply-To: <59851@nixpkgs.nixlore.dev>
References: <59851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59851#issuecomment-484908408
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shirona & @sio-k the setup.sh missing issue is separate and is already fixed both in master and 19.03 (see https://github.com/NixOS/nixpkgs/pull/59326), but it'll take a bit until it reaches the channels. Steam seems to run just fine even without the updated runtime from #59838
