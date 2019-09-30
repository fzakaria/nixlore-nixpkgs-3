From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix search doesn't give any results
Date: Mon, 30 Sep 2019 15:34:31 +0000
Message-ID: <70054.c536618548@nixpkgs.nixlore.dev>
In-Reply-To: <70054@nixpkgs.nixlore.dev>
References: <70054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70054#issuecomment-536618548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's not the behavior I have:
```
$ nix search -u gcc
* nixpkgs.distccMasquerade (distcc-masq-gcc)

* nixpkgs.gcc (gcc-wrapper)
  GNU Compiler Collection, version 8.3.0 (wrapper script)
...
```
