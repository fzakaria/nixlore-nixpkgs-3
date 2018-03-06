From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Tue, 06 Mar 2018 14:16:54 +0000
Message-ID: <19154.c370794865@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-370794865
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`k3b` package doesn't have `K3bsetup` executable anymore:
```
$ ls $(nix-build '<nixpkgs>' -A k3b --no-out-link)/bin
k3b
```
It also seems to work for me now. Could someone else try it out?
