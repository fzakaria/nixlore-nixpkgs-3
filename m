From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Wed, 06 Aug 2025 18:49:43 +0000
Message-ID: <81815.c3161227575@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-3161227575
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheRedstoneDEV-DE awesome news! It would be great to get some pointers indeed on how to deal with such situation.

> Unrelated but fwiw: I figured out the dependencies of vahatracker:

```
$ git clone https://github.com/rdybka/vht && cd vht
$ nix-shell -p pipx pipewire jack2 python312 python312Packages.pygobject3 gtk3 --command "pipx install vht --system-site-packages --force && vht"
```
