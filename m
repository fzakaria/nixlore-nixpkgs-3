From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode does not build (declarative installation)
Date: Fri, 15 Feb 2019 07:09:31 +0000
Message-ID: <55790.c463932222@nixpkgs.nixlore.dev>
In-Reply-To: <55790@nixpkgs.nixlore.dev>
References: <55790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55790#issuecomment-463932222
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my side, I've built a vm with this configuration without problems on the tip of the release-18.09 branch.
> 
> Additionally, it appears that you've used `nixos-rebuild` without `sudo` which is probably why you got the permission error
> 
> ```
> error: creating symlink from '/etc/nixos/result.tmp-3316-1727452871' to '/nix/store/895d0vwd0zmh00sp2gn5lxha8khyzj64-nixos-system-nixos-18.09.2108.8008d0bbc69': Permission denied
> ```

Not sure what a vm would have to do with this. Guessing that you're likening the build process of vscode to the vm in the given environment.
Correct: i forgot to change to root (`su` for anyone reading this who doesn't know).
