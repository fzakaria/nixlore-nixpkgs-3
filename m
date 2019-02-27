From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave browser does not start
Date: Wed, 27 Feb 2019 00:19:04 +0000
Message-ID: <56431.c467670112@nixpkgs.nixlore.dev>
In-Reply-To: <56431@nixpkgs.nixlore.dev>
References: <56431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56431#issuecomment-467670112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on master or with the version you have installed.

I think the issue might be with  `nix-env` because of the warning
```
warning: there are multiple derivations named 'brave-0.59.34'; using the first one
```
