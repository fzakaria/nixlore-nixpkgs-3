From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs.extend for adding overlays
Date: Thu, 18 Oct 2018 21:25:03 +0000
Message-ID: <47430.c431169250@nixpkgs.nixlore.dev>
In-Reply-To: <47430@nixpkgs.nixlore.dev>
References: <47430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47430#issuecomment-431169250
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do like
```nix
stage-fixpoint // {
  extend = ...;
  appendOverlays = ...;
}
```
so packages in nixpkgs cannot refer to this?
