From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon DE: volume get's turned up to max randomly
Date: Fri, 25 Jan 2019 23:18:02 +0000
Message-ID: <54594.c457768064@nixpkgs.nixlore.dev>
In-Reply-To: <54594@nixpkgs.nixlore.dev>
References: <54594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54594#issuecomment-457768064
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if we all can agree that having ear splitting volume isn't user friendly to ever happen
no matter what the solution is, we can add

```
flat-volumes = no
```

to https://github.com/NixOS/nixpkgs/blob/f3e03ff43876eaf033555d8db6930ee945b186d0/nixos/modules/config/pulseaudio.nix#L181
