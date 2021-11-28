From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Sun, 28 Nov 2021 13:09:34 +0000
Message-ID: <82462.c981083029@nixpkgs.nixlore.dev>
In-Reply-To: <82462@nixpkgs.nixlore.dev>
References: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462#issuecomment-981083029
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be still present. `wlan0` doesn't even show up on the Pi 3. The only workaround is to use an older version of firmware-linux.
