From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 26 Mar 2017 16:20:01 +0000
Message-ID: <24172.c289294552@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289294552
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin 
```nixos-rebuild  -I nixpkgs=/home/alice/nixpkgs  --show-trace build-vm  && sed 's/-m 384/-m 4096/' result/bin/run-bobs-vm|bash```
