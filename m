From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway crashed after `nixos-rebuild switch`
Date: Fri, 29 Nov 2019 13:41:43 +0000
Message-ID: <74626.c559793830@nixpkgs.nixlore.dev>
In-Reply-To: <74626@nixpkgs.nixlore.dev>
References: <74626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74626#issuecomment-559793830
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following explains why the fingerprint does still change:
```
Affected unit fingerprints: /nix/store/q1bajnw02f40l41vpmm5cqprw6dxm7b2-dbus-1.12.16/etc/systemd/system/dbus.socket -> /nix/store/bzh47mk7hhz8pw1djxqkn5rpz93334bs-dbus-1.12.16/etc/systemd/system/dbus.socket
```

But I'll have to go AFK now.

**Edit:** Btw for the meantime it might not hurt to revert 89806e95363f06869c9de18586e32c8ef65bd2fd until we find a proper solution (I really don't like issues that cause my graphical session to crash).
