From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The name org.freedesktop.fwupd was not provided by any .service files
Date: Wed, 01 May 2019 10:13:05 +0000
Message-ID: <60619.c488249911@nixpkgs.nixlore.dev>
In-Reply-To: <60619@nixpkgs.nixlore.dev>
References: <60619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60619#issuecomment-488249911
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I installed it via systemPackages and rebooted but I get:
```
sudo LANG=C fwupdmgr get-devices
Error calling StartServiceByName for org.freedesktop.fwupd: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit fwupd.service not found
```
