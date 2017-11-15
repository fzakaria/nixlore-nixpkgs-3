From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: init at 0.7.4
Date: Wed, 15 Nov 2017 13:21:44 +0000
Message-ID: <31669.r76778619@nixpkgs.nixlore.dev>
In-Reply-To: <31669@nixpkgs.nixlore.dev>
References: <31669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31669#pullrequestreview-76778619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/scmlh8y07lq5gj9b721smyw3bri646cg-libXinerama-1.1.3-dev
  /nix/store/xgw0w84jd5grl106wr2bhqvwpqh6xpj1-libfm-extra-1.2.5
fetching path ‘/nix/store/g2yidlgisz1m868dc6a8yafwmd8xsmbm-xineramaproto-1.2.1’...
fetching path ‘/nix/store/xgw0w84jd5grl106wr2bhqvwpqh6xpj1-libfm-extra-1.2.5’...
unable to connect to ‘mac1’
unable to open SSH connection to ‘mac1’, trying other available machines...
building path(s) ‘/nix/store/r33dkcd75avjrgnb80mv7j4pnwbc0469-source’
killing process 1104
killing process 1102
error: a ‘x86_64-darwin’ is required to build ‘/nix/store/dh1ipw5v584yg9ifk5sf8cs9s416krip-source.drv’, but I am a ‘x86_64-linux’
```
