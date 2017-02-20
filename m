From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 16:58:19 +0000
Message-ID: <23020.c281131277@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281131277
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg,

```
 ~  cat /sys/module/kvm_intel/parameters/nested 
N
```

Am I safe with this (I haven't dealt with nested virt before)?

Anyway, I agree that this feels like something kernel or hardware-related...

EDIT: I have also suspected filesystems but one of my machines has ZFS and other btrfs -- different enough IMO...
