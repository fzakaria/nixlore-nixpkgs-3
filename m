From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move certain GNOME3 options to programs
Date: Sat, 10 Aug 2019 14:48:31 +0000
Message-ID: <66398.r273428179@nixpkgs.nixlore.dev>
In-Reply-To: <66398@nixpkgs.nixlore.dev>
References: <66398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66398#pullrequestreview-273428179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good, seems to work now.

```
building the system configuration...
trace: warning: The option `services.gnome3.gpaste.enable' defined in `/home/jtojnar/Projects/nix-playground/gdm-fail.nix' has been renamed to `programs.gpaste.enable'.
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
