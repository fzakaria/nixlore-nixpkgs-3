From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Update some mate packages patch version
Date: Mon, 23 Sep 2019 23:31:55 +0000
Message-ID: <69293.c534324781@nixpkgs.nixlore.dev>
In-Reply-To: <69293@nixpkgs.nixlore.dev>
References: <69293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69293#issuecomment-534324781
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing these errors in the journal
```
Unable to contact datetime settings daemon: Error calling StartServiceByName for org.mate.SettingsDaemon.DateTimeMechanism: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ServiceNotFound: Bus name not found in system service directory
```

Other than this, everything seems fine when testing in a VM.
