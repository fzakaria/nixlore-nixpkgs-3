From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rngd: Fails to start with "can't open any entropy source"
Date: Thu, 08 Nov 2018 21:56:40 +0000
Message-ID: <31648.c437170459@nixpkgs.nixlore.dev>
In-Reply-To: <31648@nixpkgs.nixlore.dev>
References: <31648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31648#issuecomment-437170459
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have rng-tools v6.6 but your service unit is still trying to run it with `rngd -f -v` then it will be solved once #49778 reaches your channel.
