From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Wed, 30 Oct 2019 10:33:28 +0000
Message-ID: <70520.c547836388@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-547836388
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @joepie19.  I patched it locally, for me, by adding an overlay in `/etc/nixos/configuration.nix` - https://ww.telent.net/2019/10/2/light_touch_regulation , but it does need an awful lot of package rebuilding as  a result

I should add that I don't have a commit bit myself, if anyone in the conversation is wondering why I haven't done it already
