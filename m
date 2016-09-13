From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] virtualbox: 5.0.26 -> 5.1.6
Date: Tue, 13 Sep 2016 06:15:00 +0000
Message-ID: <18540.c246585317@nixpkgs.nixlore.dev>
In-Reply-To: <18540@nixpkgs.nixlore.dev>
References: <18540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18540#issuecomment-246585317
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht: So far looking good except that the `systemd-detect-virt` subtest is failing. Haven't figured out the exact reason for the failure yet and will do that after a few hours of sleep.

@calbrecht, @dguibert, @DamienCassou, @globin: Can you test these changes on a real system?
