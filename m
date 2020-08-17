From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Mon, 17 Aug 2020 10:30:34 +0000
Message-ID: <87268.c674801076@nixpkgs.nixlore.dev>
In-Reply-To: <87268@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#issuecomment-674801076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that we were using the generic `/var/lib/containers`, but now because podman et al. also use that generic name, we feel like we should change our container implementation to a different location?
