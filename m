From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Sun, 07 Jun 2020 17:48:16 +0000
Message-ID: <80280.c640254731@nixpkgs.nixlore.dev>
In-Reply-To: <80280@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#issuecomment-640254731
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we now install org-roam from our NixOS configuration?

I've tried the obvious way, by adding `org-roam` to my `epkgs.melpaStablePackages` definitions, and I get the following error when I try to build:
```
error: undefined variable 'org-roam' at /etc/nixos/emacs.nix:16:7
```

Two of you have made public your NixOS configurations; I cloned them and grepped (case insensitive) for `roam` and found nothing.

Here's [the commit where I made the change](https://github.com/JeffreyBenjaminBrown/nixos-experiments/commit/8c652d41f7eb04234adbe393502e2b113cff712a), and here's the [complete file including that change](https://github.com/JeffreyBenjaminBrown/nixos-experiments/blob/org-roam/emacs.nix).
