From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Thu, 15 Oct 2020 09:01:17 +0000
Message-ID: <41189.c709015808@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-709015808
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having VSCode Live Share work on NixOS would be very very useful :-)

It does though? https://github.com/msteen/nixos-vsliveshare
Unless you meant with `vscode-with-extensions`, then sure.

@jraygauthier I am definitely OK with that! It would be awesome if you managed to get it to work when you just include it in `vscode-with-extensions`, without any additional fixes needed. If you do, be sure to make yourself the sole maintainer, as I don't actually use Live Share myself. And I think this project really needs an active maintainer, as many people truly depend on it for their work (some sadly even dropped NixOS because of it). I just like the idea of the feature and VS Code, but haven't really had the need myself.
