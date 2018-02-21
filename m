From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons in KDE applications running outside Plasma
Date: Wed, 21 Feb 2018 12:49:35 +0000
Message-ID: <25762.c367315495@nixpkgs.nixlore.dev>
In-Reply-To: <25762@nixpkgs.nixlore.dev>
References: <25762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25762#issuecomment-367315495
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel i've tried to set it with `qt5ct` but i see this error message:

```
nix-shell -p qt5ct
```

inside this shell:
```
qt5ct 
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
Aborted
```

```
nixos-version 
18.03pre124015.f59a0f7f1a6 (Impala)
```
