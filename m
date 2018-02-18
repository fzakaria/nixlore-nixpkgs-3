From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Sun, 18 Feb 2018 19:25:08 +0000
Message-ID: <34822.c366540410@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-366540410
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my build with the patch worked, but /nix/store/d875x2p6axiws57is2bbzn148agf9h86-firefox-58.0.2 (downloaded substitute) gives me:
```
Sandbox: seccomp sandbox violation: pid 16979, tid 17120, syscall 16, args 44 2147767296 140236979680600 105 0 0.
Sandbox: seccomp sandbox violation: pid 16979, tid 17120, syscall 16, args 44 2147767296 140236979680616 105 0 0.
[Child 16979, MediaPlayback #3] WARNING: 7f8b7d4bb040 OpenCubeb() failed to init cubeb: file /build/firefox-58.0.2/dom/media/AudioStream.cpp, line 387
[Child 16979, MediaPlayback #3] WARNING: Decoder=7f8b6d691400 [OnMediaSinkAudioError]: file /build/firefox-58.0.2/dom/media/MediaDecoderStateMachine.cpp, line 3642
JavaScript error: undefined, line 0: Error: Could not establish connection. Receiving end does not exist.
JavaScript error: chrome://browser/content/ext-browser.js, line 0: Error: Invalid tab ID: -1
JavaScript error: chrome://browser/content/ext-browser.js, line 0: Error: Invalid tab ID: -1
JavaScript error: chrome://browser/content/ext-browser.js, line 0: Error: Invalid tab ID: -1
JavaScript error: chrome://browser/content/ext-browser.js, line 0: Error: Invalid tab ID: -1
```
that somehow has no sound again.
