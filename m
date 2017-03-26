From: "crocket" <crocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 26 Mar 2017 12:17:36 +0000
Message-ID: <24346.c289279476@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-289279476
X-GitHub-Login: crocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like some other init systems better than systemd

@0xABAB I'm just curious of which init systems you prefer to systemd.

> even if you fail to convince people to merge changes into NixOS, the truly unmergeable part will be small and maintainable by a minimal team

@7c6f434c It is economically infeasible for me to head a development effort. I'm not a developer.

I just wanted to know whether NixOS will accept replacement of systemd. It seems that the NixOS core team would allow replacement of systemd if a sufficiently large amount of manpower was directed toward it. So, I surmise there is a tangible possibility that NixOS will replace systemd in the foreseeable future. The possibility may or may not materialize. That's all I wanted to know for now.

> I don't think anyone would be really opposed to having a service abstraction layer and that many would welcome it as long as it actually implemented cleanly :)

@globin systemd and OpenRC have different assumptions and different capabilities. It would be difficult to write a service abstraction layer that wraps around both systemd and OpenRC. I think writing a new init system for NixOS or just adopting any other simple init system might be cheaper. Or, just fork OpenRC, and use it in NixOS.
