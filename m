From: "smarwei" <smarwei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Fri, 06 Jan 2023 12:04:22 +0000
Message-ID: <4002.c1373546084@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-1373546084
X-GitHub-Login: smarwei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm still experiencing this problem:
```
sudo nixos-rebuild switch
[ ... ]
activating the configuration...
setting up /etc...
reloading user units for smar...
setting up tmpfiles
Failed to start local-fs.target: Unit boot-efi.mount is masked.
```
I'm on nixos 22.11, should the fix be included there already?
