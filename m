From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra tests fail on nixos-17.03
Date: Wed, 19 Apr 2017 08:56:36 +0000
Message-ID: <25016.c295172574@nixpkgs.nixlore.dev>
In-Reply-To: <25016@nixpkgs.nixlore.dev>
References: <25016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25016#issuecomment-295172574
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be:

```
Can't locate Nix/Store.pm in @INC
```

@edolstra any idea how to fix that?
