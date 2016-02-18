From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Thu, 18 Feb 2016 19:25:39 +0000
Message-ID: <11254.c185876396@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-185876396
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give an example config? Whether or not I have

```
  i18n.inputMethod.ibus = {
    enable = true;
    plugins = [ pkgs.ibus-anthy ];
  };
```

I get

```
error: The option value `i18n.inputMethod.enabled' in `/home/james/ericsagnes-nixpkgs/nixos/modules/rename.nix' is not a null or one of "ibus", "fcitx", "nabi", "uim".
```

. I've tried actually setting that attribute (`i18n.inputMethod.enabled = "ibus";`), too.
