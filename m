From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add disk type storage to libvirt
Date: Tue, 11 Apr 2017 12:40:28 +0000
Message-ID: <24822.c293247446@nixpkgs.nixlore.dev>
In-Reply-To: <24822@nixpkgs.nixlore.dev>
References: <24822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24822#issuecomment-293247446
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can build your system from a nixpkgs working tree:

```
$ sudo nixos-rebuild switch -I nixpkgs=$PWD
```
