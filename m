From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Update alacritty to 0.2.0
Date: Tue, 25 Sep 2018 13:38:21 +0000
Message-ID: <46807.c424346742@nixpkgs.nixlore.dev>
In-Reply-To: <46807@nixpkgs.nixlore.dev>
References: <46807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46807#issuecomment-424346742
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a successful build from staging [here](https://hydra.nixos.org/build/81735082#tabs-details)

To try it out:
```bash
$ nix-store -r /nix/store/18591805zyc6l8p5h2ifzd574fqxiihk-alacritty-0.2.0
$ /nix/store/18591805zyc6l8p5h2ifzd574fqxiihk-alacritty-0.2.0/bin/alacritty
```

Scrollback is working well :D
