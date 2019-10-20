From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sun, 20 Oct 2019 00:10:28 +0000
Message-ID: <71212.c544207775@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544207775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so testing with `bspwm` appears to give some more apparent failures.
```
[  121.326242] gnome-session[851]: gnome-session-binary[851]: WARNING: Application 'bspwm.desktop' failed to register before timeout
[  121.333065] gnome-session-binary[851]: Unrecoverable failure in required component bspwm.desktop
[  121.338569] gnome-session-binary[851]: WARNING: Application 'bspwm.desktop' failed to register before timeout
```

^ that happens and we get the `fail whale`, though I can clearly see bspwm running fine.
