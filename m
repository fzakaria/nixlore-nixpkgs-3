From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Fri, 15 Nov 2019 17:45:26 +0000
Message-ID: <24374.c554459278@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-554459278
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can list system generations with this:

```sh
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
```
