From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.8 -> 1.1.9
Date: Mon, 10 Jun 2019 10:04:08 +0000
Message-ID: <61269.c500362725@nixpkgs.nixlore.dev>
In-Reply-To: <61269@nixpkgs.nixlore.dev>
References: <61269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61269#issuecomment-500362725
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseaudio can't load the Alsa library which has an unresolved symbol named _pa_alsa_ucm_device_update_available_.

Found a similar problem report:
https://www.linuxquestions.org/questions/slackware-14/pulseaudio-mon-may-13-22-53-13-utc-2019-a-4175654115/
