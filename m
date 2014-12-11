From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Thu, 11 Dec 2014 17:43:41 +0000
Message-ID: <5283.c66657996@nixpkgs.nixlore.dev>
In-Reply-To: <5283@nixpkgs.nixlore.dev>
References: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283#issuecomment-66657996
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this just by starting VirtualBox. An error dialog with the same text also shows up.

```
[ambro@nixos:~]$ VirtualBox 
VirtualBox: Error -10 in SUPR3HardenedMain!
VirtualBox: Effective UID is not root (euid=1000 egid=1000 uid=1000 gid=1000)

VirtualBox: Tip! It may help to reinstall VirtualBox.
```
