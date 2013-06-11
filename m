From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Tue, 11 Jun 2013 09:31:25 +0000
Message-ID: <490.c19251121@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-19251121
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

groff compiles just fine for me:

```
[simons@freebsd-8 ~/nixpkgs]$ nix-build -o /tmp/groff ~/nixpkgs -A groff 
/nix/store/jaf2pjl9acb5p30180iw8ls50hlvqjic-groff-1.22.2
```

Does anyone know where I can see the error that Hydra is running into?
