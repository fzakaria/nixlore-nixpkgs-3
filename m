From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Wed, 11 Feb 2015 17:05:02 +0000
Message-ID: <5331.c73919447@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-73919447
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the default shell to fish with the new module would result in a shell that doesn't inherit any environment from `${config.system.build.setEnvironment}`, as bash and zsh do.
