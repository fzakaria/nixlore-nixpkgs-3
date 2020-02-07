From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Fri, 07 Feb 2020 14:49:18 +0000
Message-ID: <79310.c583422638@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-583422638
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to dig into this more later, but if I capture stdout, this appears when I click the play button

```
[Child 30774, MediaDecoderStateMachine #1] WARNING: 7f4098ccdfc0 OpenCubeb() failed to init cubeb: file /build/firefox-72.0.2/dom/media/AudioStream.cpp, line 317
[Child 30774, MediaDecoderStateMachine #1] WARNING: Decoder=7f4097f99800 [OnMediaSinkAudioError]: file /build/firefox-72.0.2/dom/media/MediaDecoderStateMachine.cpp, line 3689
```
