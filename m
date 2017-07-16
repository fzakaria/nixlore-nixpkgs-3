From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Sun, 16 Jul 2017 11:06:07 +0000
Message-ID: <27400.c315601873@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-315601873
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running with
```
nix.extraOptions = ''
  binary-caches-parallel-connections = 24
'';
```
Don't know if that applies to your issue.
