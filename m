From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Thu, 28 Sep 2017 19:16:08 +0000
Message-ID: <28459.c332936632@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-332936632
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to include this:
```nix
   # ...
      rustRegistry = super.callPackage "${nix_store}/rust-packages.nix" { };
   # ...
```
I'd like to write an automatic updater for rustRegistry :)
