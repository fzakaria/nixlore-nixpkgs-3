From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 19:31:04 +0000
Message-ID: <69404.c535176297@nixpkgs.nixlore.dev>
In-Reply-To: <69404@nixpkgs.nixlore.dev>
References: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404#issuecomment-535176297
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The journal tells that the service was not found:
```
dbus-daemon[1112]: [system] Activated service 'org.opensuse.Snapper' failed: Bus name not found in system service directory
```

I found the same problem e.g. for _org.opensuse.CupsPkHelper.Mechanism_.
