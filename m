From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtbase build fails on darwin
Date: Thu, 16 May 2019 15:11:28 +0000
Message-ID: <61585.c493108922@nixpkgs.nixlore.dev>
In-Reply-To: <61585@nixpkgs.nixlore.dev>
References: <61585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61585#issuecomment-493108922
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtbase.x86_64-darwin
Available from the binary cache:
```
# git rev-parse HEAD
ab1ac905b43a1dc64a00cacd0ccf31a6d0bc572c
# nix-build . -A qt5.qtbase                            
/nix/store/d8cj8shv0n3ridr8jfqvhwcnh701ff2j-qtbase-5.11.3-bin
```
