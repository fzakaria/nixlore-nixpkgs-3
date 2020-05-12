From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: channels do not advance? (e.g. nixos-unstable-small)
Date: Tue, 12 May 2020 07:22:03 +0000
Message-ID: <86922.c627162289@nixpkgs.nixlore.dev>
In-Reply-To: <86922@nixpkgs.nixlore.dev>
References: <86922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86922#issuecomment-627162289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't even need a local checkout, e.g.:
```bash
nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/archive/683c682.tar.gz ...
```
