From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 06 Apr 2014 17:17:59 +0000
Message-ID: <1119.c39673916@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39673916
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor - I must say that I might have added an extra command or two in my "configuration.nix" when trying to make virt-manager work, so I appreciate your double-checking the requirements there.

I tried using only the options you recommend above, but I get the same DBus error. Did you not have the `services.dbus.enable = true;` option set in your configuration?

```
    Error starting Virtual Machine Manager: Failed to contact configuration server;
```
