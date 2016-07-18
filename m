From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Mon, 18 Jul 2016 07:22:54 +0000
Message-ID: <5632.c233253203@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-233253203
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to `~/.config/pulse/daemon.conf` seems to have fixed things:

```
flat-volumes = no
```
