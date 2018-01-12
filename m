From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Fri, 12 Jan 2018 09:14:22 +0000
Message-ID: <33748.c357184211@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-357184211
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, disregard my comment above (nixpkgs patch around the firefox issue).

If I understand correctly you want to do something like this in `configuration.nix` to make browserpass work now:
```nix
 nixpkgs.config.firefox.enableBrowserPass = true;
```
