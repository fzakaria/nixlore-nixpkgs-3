From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 16:44:59 +0000
Message-ID: <16790.c231410591@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231410591
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something strange is going on in the environment, following works for me:

```
$ nix-store -r /nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4
$ /nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump --help
...
```
