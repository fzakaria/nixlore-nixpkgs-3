From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Sat, 20 Jul 2019 23:04:26 +0000
Message-ID: <64575.c513505410@nixpkgs.nixlore.dev>
In-Reply-To: <64575@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#issuecomment-513505410
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have 
```
nix why-depends  nixpkgs.xdg-desktop-portal nixpkgs.flatpak            
/nix/store/h2vi44w2dic33314cxl3wjik1wc0sb6m-xdg-desktop-portal-1.2.0
╚═══libexec/.xdg-desktop-portal-wrapped: …emed icon (%s) is ok./nix/store/hzaw16dk8sfxw6c5d9zivxnpmq0w23q8-flatpak-1.2.4/libexec/flatpak-v…
    => /nix/store/hzaw16dk8sfxw6c5d9zivxnpmq0w23q8-flatpak-1.2.4
```
If someone can help interpret this output...
