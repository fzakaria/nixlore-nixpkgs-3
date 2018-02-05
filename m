From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlFull: Add http2Support for darwin
Date: Mon, 05 Feb 2018 19:08:05 +0000
Message-ID: <34339.c363188561@nixpkgs.nixlore.dev>
In-Reply-To: <34339@nixpkgs.nixlore.dev>
References: <34339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34339#issuecomment-363188561
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like this being conditional, we can allow xz if the linux stdenv already depends on it.
