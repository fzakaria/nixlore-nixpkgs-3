From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 27 May 2020 20:55:27 +0000
Message-ID: <85690.c634934296@nixpkgs.nixlore.dev>
In-Reply-To: <85690@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#issuecomment-634934296
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[From my nixcfg](https://github.com/colemickens/nixcfg/blob/8aac50b1066c4aca861ef8798172fa0ab4c8d52e/home/users/cole/gui.nix#L92): home-manager makes it easy:

```
    home-manager.users.cole = { pkgs, ... }: {
      programs = {
        obs-studio = {
          enable = true;
          plugins = with pkgs; [ obs-wlrobs obs-v4l2sink ];
        };
      };
    };
```
