From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skktools: init at 1.3.3
Date: Wed, 25 Oct 2017 11:26:09 +0000
Message-ID: <30778.c339298961@nixpkgs.nixlore.dev>
In-Reply-To: <30778@nixpkgs.nixlore.dev>
References: <30778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30778#issuecomment-339298961
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that the derivation in `skktools/default.nix` has a `name` nonconforming to the standard convention:
```
  name = "skktools";
```
I've pushed a fix to `pr-skktools-init` and my apologies for any inconvenience it may have caused.
