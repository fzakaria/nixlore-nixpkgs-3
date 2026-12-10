From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Thu, 10 Dec 2026 04:08:47 +0000
Message-ID: <574920.c7574684349@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7574684349
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210040847.QuMQB7jI62Hpii_Dvfydx7wuFnN6uHoc3ZbIWFRdOfY@z>

why this option is mandatory?

```
ERROR   stderr)        error: The option `services.bulwark.settings.pluginSigningKeyFile' was accessed but has no value defined. Try setting the option.
```
