From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sun, 03 Mar 2019 15:32:54 +0000
Message-ID: <23926.c469033888@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-469033888
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anybody runs into this:

run
```
nixos-rebuild boot
```

instead of

```
nixos-rebuild switch
```

and it will remove the old kernels
