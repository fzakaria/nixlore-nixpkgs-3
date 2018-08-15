From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 21:14:43 +0000
Message-ID: <45075.c413339391@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413339391
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 

`fwupd` is 1.1.0. 

ESP is at `/boot/efi`.

Gist of verbose log: https://gist.github.com/tadfisher/68177cad660e3d19b2bde51e78c0172d

Contents of `/etc/fwupd/uefi.conf`:

```
[uefi]
OverrideESPMountPoint=/boot/efi
```
