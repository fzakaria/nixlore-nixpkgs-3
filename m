From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epoxy: 1.3.1 -> 1.5.0, add mesa to libepoxy runpath as fallback
Date: Sun, 18 Mar 2018 10:31:31 +0000
Message-ID: <35369.c373987437@nixpkgs.nixlore.dev>
In-Reply-To: <35369@nixpkgs.nixlore.dev>
References: <35369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35369#issuecomment-373987437
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `epoxy` on darwin: 

```
patchelf: command not found
```
