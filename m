From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: add support for creating containers by specifing nixos file
Date: Tue, 08 Mar 2016 18:05:50 +0000
Message-ID: <2385.c193895136@nixpkgs.nixlore.dev>
In-Reply-To: <2385@nixpkgs.nixlore.dev>
References: <2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2385#issuecomment-193895136
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I have a configuration file called `container.nix` and I want to use it as a initial configuration used by

```
nixos-container create foo --config conatiner.nix
```

I don't want to specify and rebuilt all my containers that I'm using for different testing purposes when I rebuilt my system.
