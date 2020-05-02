From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 10:11:43 +0000
Message-ID: <86441.c622930225@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622930225
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I just wanted to make sure the module is loaded correctly. Back on Arch Linux, I had an issue I reported upstream and they were very helpful but I can't find a link to now that they switched to GitLab - https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues

Anyway, they have some relevant issues there I found from a quick glance:

- https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/832
- https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/866
