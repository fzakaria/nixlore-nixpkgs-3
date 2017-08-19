From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Sat, 19 Aug 2017 20:06:04 +0000
Message-ID: <27759.c323544925@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-323544925
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Virtual Box Machine

The same error reproduced in NixOS live cd system (default KDE desktop-manager) started in VM Virtual Box Machine:

## Steps

1. Boot NixOS Graphical live CD, 64-bit Intel/AMD in Oracle VM Virtual Box

2. Start X Window System

    $ systemctl start display-manager
 
3. Install tor-browser

    $ nix-env -iA nixos.torbrowser

4. Run tor-browser
    
    $ tor-browser

5. Open www.google.com in new tab

6. Gah. Your tab just crashed.

Error Log:
https://gist.github.com/anonymous/a57a0c4fa48d14469cdea2414b403c3a

Captured WebM video:
https://my.mixtape.moe/zmfbkj.webm
