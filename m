From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-proxy: init at 2.5.2
Date: Wed, 11 Apr 2018 02:10:53 +0000
Message-ID: <38669.c380303748@nixpkgs.nixlore.dev>
In-Reply-To: <38669@nixpkgs.nixlore.dev>
References: <38669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38669#issuecomment-380303748
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I only tested *with* a configuration. It does seem weird for it to look for a config in bindir by default. Perhaps that makes more sense on Windows?

It does read from the network... :worried:
