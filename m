From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.4.8 -> 0.3.4.9
Date: Sat, 03 Nov 2018 12:27:05 +0000
Message-ID: <49652.c435584004@nixpkgs.nixlore.dev>
In-Reply-To: <49652@nixpkgs.nixlore.dev>
References: <49652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49652#issuecomment-435584004
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Note that the update script will take care of verifying the tarball, as in
```
nix-shell maintainers/scripts/update.nix --argstr package tor
```
