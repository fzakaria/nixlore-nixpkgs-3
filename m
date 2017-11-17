From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Fri, 17 Nov 2017 00:39:48 +0000
Message-ID: <30519.c345109420@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345109420
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After finally getting round to upgrading to 17.09, I can't reproduce anymore.

NixOS version: 17.09.2075.ac35504065 (Hummingbird)
Nix version: 1.11.15
nixpkgs version: ac35504065

Output of `nix-info -m`:

    - system: `"x86_64-linux"`
    - host os: `Linux 4.9.61, NixOS, 17.09.2075.ac35504065 (Hummingbird)`
    - multi-user?: `yes`
    - sandbox: `no`
    - version: `nix-env (Nix) 1.11.15`
    - channels(root): `"nixos-17.09.2075.ac35504065"`
    - channels(kier): `""`
    - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
