From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 causes a collision
Date: Fri, 06 Mar 2020 23:17:32 +0000
Message-ID: <81933.c596004874@nixpkgs.nixlore.dev>
In-Reply-To: <81933@nixpkgs.nixlore.dev>
References: <81933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81933#issuecomment-596004874
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
collision between `/nix/store/b1w2nv306jimq369929vmmajlkqxp0kh-nvidia-x11-440.59-5.4.23-bin/origBin/nvidia-smi' and `/nix/store/s6ks1f8v73zkrrj59p0r9k3gl8yq5046-nvidia-x11-390.132-5.4.23-bin/origBin/nvidia-smi'
```
suggests that you're also trying to install `440.59`?
