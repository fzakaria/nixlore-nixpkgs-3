From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Tue, 21 May 2019 16:24:23 +0000
Message-ID: <60423.c494461950@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-494461950
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2c2
<   "/nix/store/xi9vz6lxps7qycrdn9894p7wzxc34pnb-vscode-1.33.1.drv": {
---
>   "/nix/store/g5hh6cmzkpvd983kdgyiaq3fw4l5z81p-vscode-1.33.1.drv": {
5c5
<         "path": "/nix/store/2chk74hmkyc6z8f29w68bn8a15mfk5h2-vscode-1.33.1"
---
>         "path": "/nix/store/26mdg2gr5k2k14q9vkxvn1azj5fzsapc-vscode-1.33.1"
176c176
<       "out": "/nix/store/2chk74hmkyc6z8f29w68bn8a15mfk5h2-vscode-1.33.1",
---
>       "out": "/nix/store/26mdg2gr5k2k14q9vkxvn1azj5fzsapc-vscode-1.33.1",
178a179
>       "pname": "vscode",
181a183
>       "sourceRoot": "",
```
setting `sourceRoot=""` should be safe enough given that we do
 https://github.com/NixOS/nixpkgs/blob/74d31d8b1fac3c1795754cf9546f10e235a8c9fe/pkgs/stdenv/generic/setup.sh#L885-L886
