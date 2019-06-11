From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Tue, 11 Jun 2019 19:38:07 +0000
Message-ID: <62853.c500992316@nixpkgs.nixlore.dev>
In-Reply-To: <62853@nixpkgs.nixlore.dev>
References: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853#issuecomment-500992316
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In native mode, this patch causes:

```
building '/nix/store/d4mfzz0a60abcw8370fbm80nxmkr7b3r-etc.drv'...
ln: invalid option -- 'N'
Try 'ln --help' for more information.
```

Looking at it, I'm not sure why.
