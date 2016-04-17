From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.printing.*-linux (cups) is failing
Date: Sun, 17 Apr 2016 23:09:44 +0000
Message-ID: <14748.c211126908@nixpkgs.nixlore.dev>
In-Reply-To: <14748@nixpkgs.nixlore.dev>
References: <14748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14748#issuecomment-211126908
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great ... removing `--fail` from the curl calls magically makes it work. But then there are still more errors.
