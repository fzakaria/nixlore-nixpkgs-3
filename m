From: "ThoenigAdrian" <ThoenigAdrian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Wed, 04 Mar 2020 23:57:21 +0000
Message-ID: <47201.c594947710@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-594947710
X-GitHub-Login: ThoenigAdrian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piq9117 @ORESoftware @jackTaw88  It's in **/etc/nixos/configuration.nix** . It's in the outermost layer for example you can just place it below: 

```
services.xserver.enable = true

virtualisation.docker.enable = true;
```

I assume you already know this by now :) , but maybe for the people coming afterwards this helps.
