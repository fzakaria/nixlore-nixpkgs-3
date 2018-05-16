From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Wed, 16 May 2018 17:02:00 +0000
Message-ID: <40525.c389592706@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389592706
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things failing with nox-review:

> error: build of '/nix/store/3p39fs8ffx0ypb71nvxmvlz4bb08ihka-python2.7-tflearn-0.2.1.drv', '/nix/store/d16mya1nc0inxijjmxypkpx4p633vjpz-python3.6-tensorflow-1.5.0.drv', '/nix/store/d4qdhaaj9n6lfl67s52kvi8ng8s8mn40-python3.6-edward-1.3.5.drv', '/nix/store/k5r4bbbsn00kqjhnv1bxghfxhacpihw7-python3.6-tflearn-0.2.1.drv', '/nix/store/racll38b0qkg79yd0x06yvz75h04mp2j-python2.7-edward-1.3.5.drv', '/nix/store/xk47wvbmyzjalbdfadr70v841bax4nfa-python2.7-tensorflow-1.5.0.drv' failed

they all seem to be tensorflow-related
