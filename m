From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Tue, 12 Apr 2016 08:42:30 +0000
Message-ID: <14318.c208789525@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-208789525
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an explicit reference to `/etc` in `gnome3-18/gdm/default.nix`:

```
  configureFlags = [ "--sysconfdir=/etc"  "--localstatedir=/var"
```
