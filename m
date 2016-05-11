From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Wed, 11 May 2016 18:47:26 +0000
Message-ID: <14966.c218553076@nixpkgs.nixlore.dev>
In-Reply-To: <14966@nixpkgs.nixlore.dev>
References: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966#issuecomment-218553076
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have the following in my configuration.nix, but the problem is not resolved:

`services = {
    gnome3 = {
      gnome-keyring.enable = true;
      seahorse.enable = true;
      at-spi2-core.enable = true;
    };
    dbus.packages = [ pkgs.gnome3.gnome_keyring pkgs.gnome3.gcr pkgs.gnome.GConf ];
  };`
