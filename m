From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application no longer in PATH, worked previously though?
Date: Sun, 23 Dec 2018 17:21:15 +0000
Message-ID: <52731.c449651563@nixpkgs.nixlore.dev>
In-Reply-To: <52731@nixpkgs.nixlore.dev>
References: <52731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52731#issuecomment-449651563
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -iA nixos.sox
warning: name collision in input Nix expressions, skipping '/home/chris/.nix-defexpr/channels_root/unstable'
installing 'sox-14.4.2'
error: opening lock file '/nix/var/nix/profiles/default.lock': Permission denied
```
