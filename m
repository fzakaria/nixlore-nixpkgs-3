From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some systemd fixes revolving dbus and socket activation of systemd services
Date: Thu, 11 Jun 2020 18:51:31 +0000
Message-ID: <88158.c642867067@nixpkgs.nixlore.dev>
In-Reply-To: <88158@nixpkgs.nixlore.dev>
References: <88158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88158#issuecomment-642867067
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer This has been broken for quite some time, it's not a regression with 20.03.

If we still merge this to 20.03, IMHO it should get at least a month of testing in nixos-unstable before thinking about backporting.
