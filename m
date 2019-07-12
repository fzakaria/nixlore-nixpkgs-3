From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 07:28:44 +0000
Message-ID: <64641.c510780402@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510780402
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I went to apply that change with `nixos-rebuild switch` I saw

```
trace: Default desktop manager (pantheon) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "xterm";
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  elementary-session-settings-5.0.3
```

but the build succeeded. Just a moment and I should have a core dump to share.
