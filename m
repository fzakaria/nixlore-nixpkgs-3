From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 30 May 2026 02:25:11 +0000
Message-ID: <49415.c4581345832@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-4581345832
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: `switch-to-configuration.pl` was replaced by `switch-to-configuration-ng`, which became [default in NixOS 24.11](https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.11-highlights) and `switch-to-configuration.pl` was [removed with NixOS 25.11](https://nixos.org/manual/nixos/stable/release-notes#sec-release-25.11-incompatibilities).

`switch-to-configuration-ng` still has the bug: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-4581319179

PR to fix it for that:

* https://github.com/NixOS/nixpkgs/pull/525813
