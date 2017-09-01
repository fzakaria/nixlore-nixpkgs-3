From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Fri, 01 Sep 2017 15:29:35 +0000
Message-ID: <16327.c326611007@nixpkgs.nixlore.dev>
In-Reply-To: <16327@nixpkgs.nixlore.dev>
References: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327#issuecomment-326611007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for hijacking this issue, the missing systemd unit is a different issue and it will be fixed in #28856 

```
Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.
```
