From: "sheyll" <sheyll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FISH segfault inside buildFHSUserEnv
Date: Thu, 09 May 2019 03:19:45 +0000
Message-ID: <34656.c490727966@nixpkgs.nixlore.dev>
In-Reply-To: <34656@nixpkgs.nixlore.dev>
References: <34656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34656#issuecomment-490727966
X-GitHub-Login: sheyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm this.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172422.915ce0f1e1a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sven): `"nixos-19.03.172500.aade6ded796, nixos-unstable-19.09pre178846.7defc47944f, nixpkgs-19.09pre178895.9ebc6ad944c"`
 - channels(root): `"nixos-19.03.172422.915ce0f1e1a, nixos-unstable-19.09pre178260.190727db4ea"`
 - nixpkgs: `/home/sven/.nix-defexpr/channels/nixpkgs`
```
