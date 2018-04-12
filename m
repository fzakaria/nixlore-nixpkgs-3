From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Thu, 12 Apr 2018 14:07:05 +0000
Message-ID: <33748.c380817562@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-380817562
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ firefox -v        
Mozilla Firefox 59.0.2
```
Hmmh. Installed via `environment.systemPackages = with pkgs; [ firefox ];`. Using `programs.browserpass.enable = true;` for browserpass.
