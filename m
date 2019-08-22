From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default window manager (pantheon) not found.
Date: Thu, 22 Aug 2019 01:14:41 +0000
Message-ID: <67224.c523706848@nixpkgs.nixlore.dev>
In-Reply-To: <67224@nixpkgs.nixlore.dev>
References: <67224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67224#issuecomment-523706848
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean this `trace`?
```
trace: Default desktop manager (pantheon) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "xterm";
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  elementary-session-settings-5.0.3
```

That's a known issue with using the upstream xsessions.
