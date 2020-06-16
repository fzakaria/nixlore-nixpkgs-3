From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/physlock: add suspend-then-hibernate to lockOn.suspend units
Date: Tue, 16 Jun 2020 21:12:50 +0000
Message-ID: <74589.c645014927@nixpkgs.nixlore.dev>
In-Reply-To: <74589@nixpkgs.nixlore.dev>
References: <74589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74589#issuecomment-645014927
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this commit is merged (or in case it wont), one can set `services.physlock.lockOn.extraTargets = [ "systemd-suspend-then-hibernate.service" ];` in the meanwhile.
