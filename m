From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Sun, 11 Feb 2018 21:21:05 +0000
Message-ID: <34822.c364789954@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-364789954
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. In contrast, Firefox 57.0.4 works fine.

```
[emmanuel@~/]$ firefox
1518383856972	addons.webextension.https-everywhere@eff.org	WARN	Please specify whether you want browser_style or not in your browser_action options.
Sandbox: seccomp sandbox violation: pid 15674, tid 15778, syscall 16, args 51 2147767296 140106746305336 0 0 8.
Sandbox: seccomp sandbox violation: pid 15674, tid 15778, syscall 16, args 51 2147767296 140106746305352 0 0 8.
[Child 15674, MediaPlayback #1] WARNING: 7f6d20584400 OpenCubeb() failed to init cubeb: file /build/firefox-58.0.1/dom/media/AudioStream.cpp, line 387
[Child 15674, MediaPlayback #1] WARNING: Decoder=7f6d200bf200 [OnMediaSinkAudioError]: file /build/firefox-58.0.1/dom/media/MediaDecoderStateMachine.cpp, line 3642
```
