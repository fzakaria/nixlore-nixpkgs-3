From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sat, 05 Apr 2025 22:18:37 +0000
Message-ID: <67576.c2781114620@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2781114620
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can build a VM of my configuration using
```
nix run github:Sigmanificient/dotfiles#nixosConfigurations.Sigmachine.config.system.build.vm
```

You'll be able to log in with `sigmanificient` & password `hello`. Then, use `startx` to enter the graphical session (or alternatively, `qtile start --backend wayland`)
