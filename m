From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 10:56:01 +0000
Message-ID: <85604.c616473111@nixpkgs.nixlore.dev>
In-Reply-To: <85604@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#issuecomment-616473111
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opted to make subuid/subgid users a simple list:
```
    virtualisation.podman.users = [
      "adisbladis"
    ];
```
