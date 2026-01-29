From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Thu, 29 Jan 2026 15:27:32 +0000
Message-ID: <77485.c3818406117@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-3818406117
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/polkit-org/polkit/pull/509

Edit: Yes, I no longer see the popup with https://github.com/bobby285271/nixpkgs/commit/4a25aeb495d4efe166752ec4d7bdd150bc423be7 on a `nixos-rebuild boot`, but we will need a solution for the `nixos-rebuild switch` case again (in case xfce4-power-manager rebuilds)...

Edit: I need more sleep... actually I think just fixing `org.freedesktop.policykit.exec.path` is enough.
