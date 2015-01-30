From: "joehillen" <joehillen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DNS fails during nixos-install in Virtualbox
Date: Fri, 30 Jan 2015 00:02:31 +0000
Message-ID: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066
X-GitHub-Login: joehillen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to automate building a NixOS Vagrant image [here](https://github.com/joehillen/nixbox), and I'm running into an issue with DNS.

https://gist.github.com/joehillen/93c3798956a633ecb3fa#file-nixos-install-log-L2799

To reproduce, install virtualbox and [packer](https://www.packer.io/) and run:

```
git clone https://github.com/joehillen/nixbox
cd  nixbox
make
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6066
