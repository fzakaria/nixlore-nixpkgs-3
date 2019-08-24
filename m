From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Sat, 24 Aug 2019 00:16:00 +0000
Message-ID: <67363.c524497940@nixpkgs.nixlore.dev>
In-Reply-To: <67363@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#issuecomment-524497940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4. The `share/dbus-1/*.d` paths ought to be added to docs:

    https://github.com/NixOS/nixpkgs/blob/9730ab8867df05686f25d152e8680a24e192f530/nixos/modules/services/system/dbus.nix#L46-L49

5. `share/dbus-1/session.d` path should be added here:

    https://github.com/NixOS/nixpkgs/blob/9730ab8867df05686f25d152e8680a24e192f530/pkgs/development/libraries/dbus/make-session-conf.xsl#L26
