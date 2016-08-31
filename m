From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language-puppet-1.2 Hydra build request
Date: Wed, 31 Aug 2016 22:19:58 +0000
Message-ID: <14929.c243920448@nixpkgs.nixlore.dev>
In-Reply-To: <14929@nixpkgs.nixlore.dev>
References: <14929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14929#issuecomment-243920448
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

@peti If you wish you can disable the build for `x86_64-darwin` (it is not supported). 
`i686-linux` is also failing. I will ask the maintainer if he wish to support `hruby` for `i686-linux` but I really doubt it.

As far as I am concerned I only care about `x86_64-linux` which currently builds successfully.

Of course I can PR the change if it helps.
