From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add package: luakit
Date: Wed, 04 Feb 2015 11:53:20 +0000
Message-ID: <5805.c72842465@nixpkgs.nixlore.dev>
In-Reply-To: <5805@nixpkgs.nixlore.dev>
References: <5805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5805#issuecomment-72842465
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now tells that:

``` bash
$ luakit
(.luakit-wrapped:15157): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```

But the gsettings-desktop-schemas is in the build inputs... so it seems that luakit cannot find it. Has someone an idea for this?
