From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlugins not working
Date: Thu, 12 Nov 2020 20:49:07 +0000
Message-ID: <74937.c726334226@nixpkgs.nixlore.dev>
In-Reply-To: <74937@nixpkgs.nixlore.dev>
References: <74937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74937#issuecomment-726334226
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 20.09 I got it working with e.g.:
```
 nixpkgs.config = {
    kodi.osmc-skin = true;
  };
```

rebuild and reboot :)
