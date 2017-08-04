From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create efi boot entry - No space left on device
Date: Fri, 04 Aug 2017 19:19:50 +0000
Message-ID: <27821.c320332331@nixpkgs.nixlore.dev>
In-Reply-To: <27821@nixpkgs.nixlore.dev>
References: <27821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27821#issuecomment-320332331
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
subprocess.CalledProcessError: Command '['/nix/store/xckqiwxg8la4p7ln22z7ljalbq1x70xn-systemd-232/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1
```
i think its the efi variable filesystem thats full, not the /boot filesystem
sounds like a firmware problem
