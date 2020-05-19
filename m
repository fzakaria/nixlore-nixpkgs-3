From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some systemd fixes revolving dbus and socket activation of systemd services
Date: Tue, 19 May 2020 16:13:11 +0000
Message-ID: <88158.c630924068@nixpkgs.nixlore.dev>
In-Reply-To: <88158@nixpkgs.nixlore.dev>
References: <88158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88158#issuecomment-630924068
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the networkd-vrf test failed on `aarch64`. seems flakey to me. let me try again:

@GrahamcOfBorg test systemd-timesyncd systemd-networkd systemd-networkd-vrf networking.networkd systemd
