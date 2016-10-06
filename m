From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM shows the nixbld users
Date: Thu, 06 Oct 2016 19:23:36 +0000
Message-ID: <19291.c252063107@nixpkgs.nixlore.dev>
In-Reply-To: <19291@nixpkgs.nixlore.dev>
References: <19291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19291#issuecomment-252063107
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /nix/store/j2ir0m0fbjp9x4h15f1wqc3g7nz4g514-lightdm-1.18.1/bin/lightdm --show-config
   [LightDM]
A  greeter-user=lightdm
A  greeters-directory=/nix/store/g7vpgsj1hjgc17i7ihxapvj8wrp01n27-lightdm-gtk-greeter
A  sessions-directory=/nix/store/jmf9rvrb662p0y540m3cwngxhcir6zy5-desktops

   [Seat:*]
A  xserver-command=/nix/store/1s11gz68902qjc3r74qw5568s2lhi4z7-xserver-wrapper
A  session-wrapper=/nix/store/n1pp080z4wn3q0s8dggwn1srqscqjdi4-xsession
A  greeter-session=lightdm-gtk-greeter

Sources:
A  /etc/lightdm/lightdm.conf
```

Not sure what this means :/
