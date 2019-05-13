From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers does not work with networkmanager
Date: Mon, 13 May 2019 13:19:11 +0000
Message-ID: <61230.c491818768@nixpkgs.nixlore.dev>
In-Reply-To: <61230@nixpkgs.nixlore.dev>
References: <61230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61230#issuecomment-491818768
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me:

```nix
networking.networkmanager.enable = true;
networking.nameservers = [ "1.0.0.1" "1.1.1.1" ];
```
