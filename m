From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sun, 04 Nov 2018 03:00:56 +0000
Message-ID: <42434.c435638048@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-435638048
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Do I understand correctly and this is about `nix-env` installing systemd packages? If so, this should be opened against the nix issue tracker. But TBH I don't really think it'd be a good idea, as nixos system management is designed to be reproducible and `nix-env` wouldn't really allow it, so I would guess this would be closed.

As for #19110, it appears to be about the related issue of unifying (or not) `environment.systemPackages` and `systemd.packages`.
