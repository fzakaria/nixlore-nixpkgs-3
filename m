From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-node-exporter: 0.14.0 -> 0.15.0
Date: Wed, 25 Oct 2017 15:56:53 +0000
Message-ID: <30535.c339379120@nixpkgs.nixlore.dev>
In-Reply-To: <30535@nixpkgs.nixlore.dev>
References: <30535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30535#issuecomment-339379120
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error:

```
time="2017-10-25T15:56:05Z" level=error msg="ERROR: logind collector failed after 0.001064s: unable to connect to dbus: dbus: authentication failed" source="collector.go:123"
time="2017-10-25T15:56:05Z" level=error msg="ERROR: systemd collector failed after 0.001223s: couldn't get units states: couldn't get dbus connection: dbus: authentication failed" source="collector.go:123"
```
