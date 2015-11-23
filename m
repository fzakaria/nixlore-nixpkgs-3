From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 12:48:54 +0000
Message-ID: <11224.c158925238@nixpkgs.nixlore.dev>
In-Reply-To: <11224@nixpkgs.nixlore.dev>
References: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224#issuecomment-158925238
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely part of the problem; here's the relevant line from `/etc/sddm.conf`:

```
HideUsers=nixbld1,nixbld2,nixbld3,nixbld4,nixbld5,nixbld6,nixbld7,nixbld8,nixbld9,nixbld10
```
