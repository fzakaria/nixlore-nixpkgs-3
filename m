From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix broken on FreeBSD 9.1
Date: Sun, 24 Mar 2013 23:59:58 +0000
Message-ID: <403.c15372520@nixpkgs.nixlore.dev>
In-Reply-To: <403@nixpkgs.nixlore.dev>
References: <403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403#issuecomment-15372520
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix this issue, run as super user:

```
cd /usr/ports/misc/compat8x && make install clean
```

The missing libraries will then be made available.
