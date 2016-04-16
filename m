From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.printing.*-linux (cups) is failing
Date: Sat, 16 Apr 2016 19:38:21 +0000
Message-ID: <14748.c210880488@nixpkgs.nixlore.dev>
In-Reply-To: <14748@nixpkgs.nixlore.dev>
References: <14748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14748#issuecomment-210880488
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, `cupsd -l` is NOT supposed to fork into the background, but does so because it hasn't been compiled with systemd support for some reason.
