From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails
Date: Thu, 17 Sep 2020 19:03:02 +0000
Message-ID: <8666.c694437151@nixpkgs.nixlore.dev>
In-Reply-To: <8666@nixpkgs.nixlore.dev>
References: <8666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8666#issuecomment-694437151
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was fixed in nixos-20.03. At least I can do this at commit 51d115ac89d676345b05a0694b23bd2691bf708a, which I couldn't on nixos-19.09:

```
$ nixos-rebuild build-vm-with-bootloader; echo $?
building Nix...
        building the system configuration...
0
```
