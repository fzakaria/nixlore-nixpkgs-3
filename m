From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 14 Oct 2016 09:30:39 +0000
Message-ID: <18185.c253752890@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-253752890
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example in ec2:

```
$ nix-store -r /nix/store/sl9g3vbahp48wi1d85gb4dkchykg5m6w-nixos-system-unnamed-17.03pre93673.09e4b78

$ nix-store -q --graph /nix/store/sl9g3vbahp48wi1d85gb4dkchykg5m6w-nixos-system-unnamed-17.03pre93673.09e4b78|grep python
```

So EC2 closure doesn't use Python (which is surprising?).
