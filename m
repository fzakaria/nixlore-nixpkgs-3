From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard stopped working in init ramdisk
Date: Mon, 23 Dec 2013 19:12:05 +0000
Message-ID: <1405.c31137905@nixpkgs.nixlore.dev>
In-Reply-To: <1405@nixpkgs.nixlore.dev>
References: <1405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1405#issuecomment-31137905
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right! Your commit fixes the issue: I just ran

```
nixos-rebuild -I nixpkgs=/home/simons/.nix-defexpr boot
```

and rebootet: everything is back to normal. Thank you!
