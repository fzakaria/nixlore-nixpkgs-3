From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad example in documentation for boot.loader.grub.extraEntries in the configuration.nix manual
Date: Fri, 07 Mar 2014 10:17:09 +0000
Message-ID: <1891.c37011587@nixpkgs.nixlore.dev>
In-Reply-To: <1891@nixpkgs.nixlore.dev>
References: <1891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1891#issuecomment-37011587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I don't know grub commands, but this one works for me:

```
menuentry "Windows 7" {
    set root=(hd0,2)
    chainloader +1
}
```

Shall we replace it, or any better suggestion?
