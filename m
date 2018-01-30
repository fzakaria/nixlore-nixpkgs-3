From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Tue, 30 Jan 2018 21:08:27 +0000
Message-ID: <34387.c361734684@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-361734684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsurprisingly, https://hydra.nixos.org/build/68286564 succeeds for me locally (sandboxed NixOS).
```
$ nix-hash --type sha256 /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1
1029bbe3b4ddd96f2da00a86c13e9ef7a0bd32b33723e9313e73049401f3fd75
```
