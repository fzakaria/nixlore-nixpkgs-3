From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-logind problem?
Date: Mon, 08 Dec 2014 13:26:48 +0000
Message-ID: <4923.c66115232@nixpkgs.nixlore.dev>
In-Reply-To: <4923@nixpkgs.nixlore.dev>
References: <4923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4923#issuecomment-66115232
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric here is part of my `configuration.nix` for xserver...

```
xserver = {
    enable = true;
    displayManager.kdm.enable = true;
    desktopManager.kde4.enable = true;
    videoDrivers = [ "ati_unfree" ];
    synaptics.enable = true;
};
```

I will post the logs later once I pull them. Thanks.
