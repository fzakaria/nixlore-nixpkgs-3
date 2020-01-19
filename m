From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No audio driver/MIDI devices present in Rosegarden
Date: Sun, 19 Jan 2020 11:56:00 +0000
Message-ID: <77988.c575997195@nixpkgs.nixlore.dev>
In-Reply-To: <77988@nixpkgs.nixlore.dev>
References: <77988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77988#issuecomment-575997195
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this on https://hydra.nixos.org/build/104020570/nixlog/1

```
-- Checking for module 'alsa>=0.9'
--   No package 'alsa' found
CMake Warning at CMakeLists.txt:124 (message):
  No ALSA library found: MIDI will be unavailable!
```
