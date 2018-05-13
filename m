From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Sun, 13 May 2018 15:41:34 +0000
Message-ID: <39831.c388635980@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388635980
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I was not saying that it was in scope of this particular issue. I am happy that you made `libreoffice` an improvement for NixOS, as well as that you made it easy for me to test things. I also did not say it had to be fixed in the wrapper.   

I am using NixOS (as indicated in many issues on GitHub).
```
env| grep LOCALE
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.45cd609 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
