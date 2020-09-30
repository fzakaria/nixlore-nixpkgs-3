From: "knarrff" <knarrff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't change pulseaudio sinks
Date: Wed, 30 Sep 2020 13:04:16 +0000
Message-ID: <80042.c701377046@nixpkgs.nixlore.dev>
In-Reply-To: <80042@nixpkgs.nixlore.dev>
References: <80042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80042#issuecomment-701377046
X-GitHub-Login: knarrff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is basically "works as intended" since you can specify the input/output in the app and then it tries to keep it that way per it's code

I don't see it that way. The in-app settings should not be the only place where users can change the PA settings.

Also, if set to 'as system', this uses the system-default, which isn't necessarily the device you want for Zoom, and also that cannot be changed in pavucontrol, so at the moment, the only way to change the device is in Zoom itself, which is contrary to most other applications and limits the control people have over their system.
