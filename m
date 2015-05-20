From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jumanji browser runtime dependency failure
Date: Wed, 20 May 2015 22:34:51 +0000
Message-ID: <7916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7916
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use _jumanji_ browser from nixpkgs, but it looks like it do not specify all dependencies it needs.
As i can't fix it now, maybe someone would be interesting in repairing this package.

When after successfull installation ( nix-env -i and config.nix leads to same result ) when i tried to run it, i got following result:

> *\* (.jumanji-wrapped:26906): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> 
> (.jumanji-wrapped:26906): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
> Trace/breakpoint trap

Some forums say that might be related to gsettings desktop schemas.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7916
