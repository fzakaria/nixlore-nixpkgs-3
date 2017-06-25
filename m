From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-mpris: init at 1.3.1
Date: Sun, 25 Jun 2017 17:23:05 +0000
Message-ID: <26830.c310915812@nixpkgs.nixlore.dev>
In-Reply-To: <26830@nixpkgs.nixlore.dev>
References: <26830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26830#issuecomment-310915812
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to solve this in a system service. Probably mopidy is supposed to be started in the user session (we have now better support for systemd user services requiring x11/dbus)
