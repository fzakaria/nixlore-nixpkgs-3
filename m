From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pulseaudio: Update from 4.0 to 5.0"
Date: Sun, 27 Apr 2014 12:16:27 +0000
Message-ID: <2421.c41495034@nixpkgs.nixlore.dev>
In-Reply-To: <2421@nixpkgs.nixlore.dev>
References: <2421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2421#issuecomment-41495034
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me (nixos-version => 14.10pre42635.33eced4; latest unstable channel as of now (contains pulseaudio 5.0)).

Tested by viewing some html5 videos from youtube in chromium and having no issues with sound. I have `hardware.pulseaudio.enable = true` and no special config of pulseaudio or alsa.
