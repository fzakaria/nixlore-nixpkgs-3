From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages are not overridable when used in a module
Date: Wed, 04 Apr 2018 11:49:07 +0000
Message-ID: <38345.c378572782@nixpkgs.nixlore.dev>
In-Reply-To: <38345@nixpkgs.nixlore.dev>
References: <38345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38345#issuecomment-378572782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable also unstable?

```nix
{...}: {
  boot.zfs.enableUnstable = true;
}
```
by default `linuxPackages.zfs` is used.
