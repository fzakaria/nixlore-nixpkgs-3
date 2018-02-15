From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Thu, 15 Feb 2018 21:24:02 +0000
Message-ID: <34822.c366066314@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-366066314
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> install firefox 58.0.1

Which Firefox package did you install? I think Mozilla disabled ALSA in their builds so `firefox-bin` should only have audio using PulseAudio, on the other end the `firefox` package (built from source) has it enabled.
