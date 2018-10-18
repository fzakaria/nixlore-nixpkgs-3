From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Thu, 18 Oct 2018 21:42:20 +0000
Message-ID: <48643.c431174033@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#issuecomment-431174033
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've built project with nix.useSandbox = true

That should be it

Could you please provide output of `file libRL.so`?
I got `ELF 64-bit LSB pie executable`, so it should not match neither `LSB\ shared` nor `LSB\ executable`
