From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: "Packages" and "Package Updater" useless
Date: Wed, 09 May 2018 23:01:53 +0000
Message-ID: <40254.c387900548@nixpkgs.nixlore.dev>
In-Reply-To: <40254@nixpkgs.nixlore.dev>
References: <40254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40254#issuecomment-387900548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ readlink -f $(which gpk-application)
/nix/store/27djgnchrg3vd1d6r23ffbh4h8crg80d-gnome-packagekit-3.28.0/bin/gpk-application
$ readlink -f $(which gpk-update-viewer)
/nix/store/27djgnchrg3vd1d6r23ffbh4h8crg80d-gnome-packagekit-3.28.0/bin/gpk-update-viewer
```
