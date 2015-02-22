From: "davidrusu" <davidrusu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python2 python3 failed due to bin/2to3
Date: Sun, 22 Feb 2015 15:21:15 +0000
Message-ID: <4860.c75440073@nixpkgs.nixlore.dev>
In-Reply-To: <4860@nixpkgs.nixlore.dev>
References: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860#issuecomment-75440073
X-GitHub-Login: davidrusu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command doesn't work for me with error:

```
warning: name collision in input Nix expressions, skipping ‘/home/davidrusu/.nix-defexpr/channels_root/nixos’
error: attribute ‘python’ in selection path ‘python' not found
```

 but typing out the full paths works:

```
nix-env -iA nixos.pkgs.python nixos.pkgs.python3
```

both python 2 and python 3 are installed.
