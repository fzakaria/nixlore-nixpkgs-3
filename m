From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Fri, 24 Aug 2018 21:57:15 +0000
Message-ID: <45075.c415893189@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-415893189
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope:

```
efibootmgr --verbose --create-only --label Linux-Firmware-Updater --loader '\EFI\fwupdx64.efi' -p 3
Could not prepare Boot variable: No such file or directory
```

`/dev/sda3` is mounted at `/boot/efi`.
