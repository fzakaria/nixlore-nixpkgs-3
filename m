From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 11:17:04 +0000
Message-ID: <47059.c423809055@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423809055
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the libfolks integration work for you with the `LD_LIBRARY_PATH` hack? The need to restart the session is pretty annoying to testing.

You should be able to do Alt+F2 and enter the letter `r` and press enter. This reloads the gnome session. Only works on X11 though.

> From what I have seen before that, everything seems to work, including the connection status in the menu. I am connecting through Wi-Fi with the following firewall settings:

The connection status works for me as well now, don't know why it didn't before.

> ```nix
>   networking.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; }];
>   networking.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; }];
> ```

I have those in place since before because I used kdeconnect in gnome for clipboard-sync etc.
