From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size reduction
Date: Wed, 13 May 2015 08:43:48 +0000
Message-ID: <7117.c101576569@nixpkgs.nixlore.dev>
In-Reply-To: <7117@nixpkgs.nixlore.dev>
References: <7117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7117#issuecomment-101576569
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I use

```
du -scl $(nix-store -qR ./result) | sort -n
```
