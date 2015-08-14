From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Fri, 14 Aug 2015 13:55:44 +0000
Message-ID: <9250.c131112881@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-131112881
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For instance, per-user declarative systemd services (with e.g. the same start/stop and restart-if-config-changed logic that `nixos-rebuild` has) is something that needs  `nixuser-rebuild` and can't be done with `.nixpkgs/config.nix` alone.
