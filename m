From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 17:21:03 +0000
Message-ID: <18731.c247860648@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-247860648
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IRC log from `#grub`
```
<obadz> should /boot be the EFP, or /boot/efi? (I know both work, but what's best practice)
<[anonymized_to_protect_the_innocent]> obadz: /boot/efi
<obadz> do you have any pointers to a doc that could help document that? (I'm packaging for NixOS)
<[anonymized_to_protect_the_innocent]> obadz: not off the top of my head, but basically the contents of the ESP are quite precisely defined in the UEFI specification and not a particularly good fit for the traditional contents of /boot
```
