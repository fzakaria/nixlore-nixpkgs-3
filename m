From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pick-colour-picker: icon missing
Date: Tue, 26 May 2020 14:44:09 +0000
Message-ID: <78484.c634070303@nixpkgs.nixlore.dev>
In-Reply-To: <78484@nixpkgs.nixlore.dev>
References: <78484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78484#issuecomment-634070303
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `breeze-icons` don't help:

`nix run -f channel:nixos-unstable pick-colour-picker breeze-icons -c pick-colour-picker`

But installing it using `environment.systemPackages` does, even without `breeze-icons`, on stable.

I think it should also work with nix run.
