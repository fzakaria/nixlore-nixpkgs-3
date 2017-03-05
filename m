From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 2.0.1 -> 2.1.1
Date: Sun, 05 Mar 2017 16:53:05 +0000
Message-ID: <23529.c284242809@nixpkgs.nixlore.dev>
In-Reply-To: <23529@nixpkgs.nixlore.dev>
References: <23529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23529#issuecomment-284242809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flacon segfaults on my machine, when trying to open a file (File -> Add File)

```
$ flacon
** (flacon:32274): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
(flacon:32274): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```
