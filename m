From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Sun, 22 Oct 2017 00:55:14 +0000
Message-ID: <30234.c338442748@nixpkgs.nixlore.dev>
In-Reply-To: <30234@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#issuecomment-338442748
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiled well on `nixos-unstable`, however, when running, fails with:
```
The name org.gnome.evolution.dataserver.Sources5 was not provided by any .service files
```

I do confirm gedit works, though.
