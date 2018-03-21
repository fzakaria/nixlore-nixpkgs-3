From: "hussein-aitlahcen" <hussein-aitlahcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Wed, 21 Mar 2018 10:47:56 +0000
Message-ID: <37314.c374897324@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-374897324
X-GitHub-Login: hussein-aitlahcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm aswell, experiencing the same issue.
I updated my nixpkgs channel to 18.03 and installed the last chromium to fix it.
```
nix-channel --add https://nixos.org/channels/nixpkgs-18.03-darwin nixpkgs
nix-env -iA nixpkgs.chromium
```
