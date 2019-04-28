From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Sun, 28 Apr 2019 08:52:59 +0000
Message-ID: <60312.c487359262@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-487359262
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have anything installed on my profile:

```
$ nix-env --list-generations
   2   2019-02-02 16:50:44   (current)
$ nix-env --query

```

Not sure if it's possible that there is some `result` symlink hanging around somewhere and that would cause problems.. I've run `nix-collect-garbage -d` anyway.
