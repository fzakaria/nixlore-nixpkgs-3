From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 13 May 2019 08:01:04 +0000
Message-ID: <41189.c491717339@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-491717339
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phryneas I get the following error when I paste your snippet from above:
```
error: The option value `systemd.user.services.vsliveshare-writable-workaround.Service.ExecStart' in `/nix/store/3hxy8h83s28i56fl5y39xzldykcgwbsj-source/home-manager-module.nix' is not of type `boolean or signed integer or string or list of boolean or signed integer or strings'.
(use '--show-trace' to show detailed location information)
```
