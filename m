From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openRA: Crash on start
Date: Sun, 15 May 2016 15:08:27 +0000
Message-ID: <15456.c219291158@nixpkgs.nixlore.dev>
In-Reply-To: <15456@nixpkgs.nixlore.dev>
References: <15456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15456#issuecomment-219291158
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
grep -i -e openal -e audio log
2016-05-15 17:07:50: INFO[main]: Audio: Initializing...
2016-05-15 17:07:50: INFO[main]: Audio: No audio device available, audio system not initialized
2016-05-15 17:07:50: INFO[main]: Audio: Deinitializing...
2016-05-15 17:07:50: INFO[main]: Audio: Deinitialized.
2016-05-15 17:07:53: INFO[main]: Attempting to use OpenAL audio
2016-05-15 17:07:53: INFO[main]: Audio: Initializing...
2016-05-15 17:07:53: INFO[main]: Audio: No audio device available, audio system not initialized
2016-05-15 17:07:53: INFO[main]: Audio: Deinitializing...
2016-05-15 17:07:53: INFO[main]: Audio: Deinitialized.
2016-05-15 17:07:53: INFO[main]: Failed to initialize OpenAL audio
2016-05-15 17:07:53: INFO[main]: Using dummy audio.
```
