From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Thu, 12 Sep 2019 08:17:18 +0000
Message-ID: <68498.c530718638@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-530718638
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [systemd's docs](https://github.com/systemd/systemd/blob/e947830460645ceab5574a55c1f251300dbcdc70/man/sd_bus_default.xml#L161-L167)

> This variable can contain multiple addresses separated by ;. If this variable is not set, a suitable default for the default user D-Bus instance will be used.
