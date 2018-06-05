From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Tue, 05 Jun 2018 07:25:28 +0000
Message-ID: <41328.c394608846@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394608846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41328&attempt_id=156da97b-7295-4112-afad-43763da978b7)

Attempted: home-assistant, python36Packages.voluptuous-serialize

Partial log (click to expand)
```
copying path '/nix/store/7mxqxm2cz7vcljz9fxgr4kbhyvd9wd9n-python3.6-aiohttp-3.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/20g2pnvj5h8ifr5k80br2xlcczn06npv-python3.6-cryptography-2.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jwhbd1l667mmk8pbz9dr9nbhdlkzncb4-python3.6-pyOpenSSL-17.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r4s106pyik2cv5zsvy1g42syv0ac6hbr-python3.6-urllib3-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/fkz89n27372cg25qfdv9cr6fspnafp9i-python3.6-requests-2.18.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/11khsqlg7hqh0kycyfz8f89wkjx156f7-python3.6-astral-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4nzjfjdx86awc4xwigqf5bwsknlkngpp-python3.6-aiohttp-cors-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yhjzm49icsc7xamv1zk8l24zb4c39hpp-homeassistant-0.69.1' from 'https://cache.nixos.org'...
/nix/store/yhjzm49icsc7xamv1zk8l24zb4c39hpp-homeassistant-0.69.1
/nix/store/5jhx2f95p9yaja316bq1dl8h09yl8149-python3.6-voluptuous-serialize-2018-03-10
```
