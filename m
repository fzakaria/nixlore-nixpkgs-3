From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trilium
Date: Wed, 05 Dec 2018 17:06:37 +0000
Message-ID: <51355.c444563519@nixpkgs.nixlore.dev>
In-Reply-To: <51355@nixpkgs.nixlore.dev>
References: <51355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51355#issuecomment-444563519
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, thank you @dtzWill for bringing Trilium Notes to my attention. I've only been using it for a couple of days and it's been so useful!

I have the "server" version of Trilium Notes working: https://github.com/emmanuelrosa/nixpkgs/tree/trilium-server

## How to try

```
git clone -b trilium-server https://github.com/emmanuelrosa/nixpkgs
cd nixpkgs
nix build -I nixpkgs=$PWD -f default trilium-server
./result/usr/share/trilium/trilium.sh
```

Then, open your browser and go to http://localhost:8080
