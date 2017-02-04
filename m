From: "xpe" <xpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK no longer installable due to missing downloads
Date: Sat, 04 Feb 2017 04:06:02 +0000
Message-ID: <19690.c277417076@nixpkgs.nixlore.dev>
In-Reply-To: <19690@nixpkgs.nixlore.dev>
References: <19690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19690#issuecomment-277417076
X-GitHub-Login: xpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `nix-env -i oraclejdk` I get:

```
error: selector ‘oraclejdk’ matches no derivations
```

Is this the expected behavior?

I'm running macOS Sierra and `nix-env --version` returns "nix-env (Nix) 1.11.6".
