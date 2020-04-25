From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 25 Apr 2020 17:15:55 +0000
Message-ID: <85862.c619412104@nixpkgs.nixlore.dev>
In-Reply-To: <85862@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#issuecomment-619412104
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: e.g., as simple as `postInstall = ''rm -r $out/var/{cache,log}'';` might work?

```
  rm: cannot remove '/nix/store/wgl4fhw3agf4gyc936n6yw9rqyr94kl2-nginx-1.18.0/var/cache': No such file or directory
  rm: cannot remove '/nix/store/wgl4fhw3agf4gyc936n6yw9rqyr94kl2-nginx-1.18.0/var/log': No such file or directory

```
