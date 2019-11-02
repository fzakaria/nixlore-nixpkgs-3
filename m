From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch causes my gnome wayland session to restart
Date: Sat, 02 Nov 2019 14:00:26 +0000
Message-ID: <71818.c549046438@nixpkgs.nixlore.dev>
In-Reply-To: <71818@nixpkgs.nixlore.dev>
References: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818#issuecomment-549046438
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my GNOME session restarted overnight, probably in between these two profiles:
```
/nix/var/nix/profiles/system-380-link -> /nix/store/8ikhkp93pzjv3zn494xn93ws2n7mifqr-nixos-system-golden-cloud-19.09.976.c75de8bc12c
/nix/var/nix/profiles/system-381-link -> /nix/store/ipzsmyskl239b82vqizzmai64ym1lfzx-nixos-system-golden-cloud-19.09.1019.c5aabb0d603
```

Is this amount of churn typical for a stable release? I could have sworn that 19.03 was not this turbulent.
