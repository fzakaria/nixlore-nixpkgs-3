From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Silence lndir output in symlinkJoin
Date: Sat, 27 May 2017 20:38:33 +0000
Message-ID: <26164.c304475322@nixpkgs.nixlore.dev>
In-Reply-To: <26164@nixpkgs.nixlore.dev>
References: <26164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26164#issuecomment-304475322
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `lndir` is still outputting some garbage on stderr, but I'm not sure if there's a good way to prevent that.  It looks like this:

```
/nix/store/xcsbbnz1jjsfp9py4a14nklzyz3nzaqm-time-locale-compat-0.1.1.3/nix-support:
propagated-native-build-inputs: /nix/store/1yk710b6q79935691189h1aqx8w97m5f-unordered-containers-0.2.8.0/nix-support/propagated-native-build-inputs
```
