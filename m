From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Tue, 21 Jul 2020 06:05:20 +0000
Message-ID: <84873.c661653867@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873#issuecomment-661653867
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mnacamura,

I just tried f2b2347 and got
```
nix-build -A 'cataclysm-dda-git.withMods (mods: with mods; [ tileset.UndeadPeople ])'
error: attribute 'withMods (mods: with mods; [ tileset' in selection path 'cataclysm-dda-git.withMods (mods: with mods; [ tileset.UndeadPeople ])' not found
```
Any ideas?
