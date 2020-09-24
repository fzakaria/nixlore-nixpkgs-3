From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer cannot be linked to an account
Date: Thu, 24 Sep 2020 11:58:52 +0000
Message-ID: <60411.c698298203@nixpkgs.nixlore.dev>
In-Reply-To: <60411@nixpkgs.nixlore.dev>
References: <60411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60411#issuecomment-698298203
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service declaration seems to work,

the following works as expected:
``` nix
services.teamviewer.enable = true;
```
