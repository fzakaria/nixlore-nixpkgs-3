From: "kamoshi" <kamoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Sun, 27 Dec 2026 15:08:29 +0000
Message-ID: <377827.c8123412085@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-8123412085
X-GitHub-Login: kamoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227150829.CrjOd1TbMY_wI4th61pt-CI3bAS3fZus2bXpoXkxzZU@z>

```
UNIT                                  EXPOSURE PREDICATE HAPPY
kavita.service                             9.2 UNSAFE    😨
nsd.service                                9.6 UNSAFE    😨
caddy.service                              7.9 EXPOSED   🙁
forgejo-runner-m920x.service               8.2 EXPOSED   🙁
```

- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/kavita.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/nsd.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/caddy/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/forgejo-runner.nix
