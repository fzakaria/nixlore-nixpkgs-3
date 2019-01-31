From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio regression OSX
Date: Thu, 31 Jan 2019 09:49:28 +0000
Message-ID: <54919.c459282403@nixpkgs.nixlore.dev>
In-Reply-To: <54919@nixpkgs.nixlore.dev>
References: <54919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54919#issuecomment-459282403
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup you correct @adisbladis newest version works fine
```
nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/b61797baf3d9bf41c3f0767e809fc97157b1624e.tar.gz -p minio
```
