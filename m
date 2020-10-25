From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Sun, 25 Oct 2020 06:29:01 +0000
Message-ID: <53110.c716101331@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-716101331
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still confusing. `tracker daemon --list-miners-available` says none available and Settings -> Search -> Search Locations is greyed out. But there's a tracker process running.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.1, NixOS, 21.03pre248170.007126eef72 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248170.007126eef72, home-manager"`
 - channels(austin): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
