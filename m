From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: Automatically detect Gutenprint in drivers
Date: Thu, 24 Aug 2017 13:15:28 +0000
Message-ID: <28423.c324631358@nixpkgs.nixlore.dev>
In-Reply-To: <28423@nixpkgs.nixlore.dev>
References: <28423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28423#issuecomment-324631358
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the following warning ok?:
```
trace: warning: The option `services.printing.gutenprint' defined in `/etc/nixos/configuration.nix' has been changed to `services.printing.drivers' that has a different type. Please read `services.printing.drivers' documentation and update your configuration accordingly.
```
