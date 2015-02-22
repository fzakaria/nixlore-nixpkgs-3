From: "cryptism" <cryptism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Sun, 22 Feb 2015 23:17:37 +0000
Message-ID: <6175.c75470317@nixpkgs.nixlore.dev>
In-Reply-To: <6175@nixpkgs.nixlore.dev>
References: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175#issuecomment-75470317
X-GitHub-Login: cryptism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I had stated before that I wasn't actually interested in deleting the running profile, I've managed to get the desired response I had needed by setting the `boot.loader.timeout` option in the config to 0, so it's reasonable to close.
