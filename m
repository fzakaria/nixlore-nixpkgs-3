From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/none: remove
Date: Thu, 02 Apr 2020 16:36:44 +0000
Message-ID: <84037.c607956331@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037#issuecomment-607956331
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this change made it impossible to login with lightdm because `/nix/store/XXXX-desktops/share/xsessions` was empty:
```
[+68.72s] DEBUG: Seat seat0: Failed to find session configuration xsession
[+68.72s] DEBUG: Seat seat0: Can't find session 'xsession'
```
