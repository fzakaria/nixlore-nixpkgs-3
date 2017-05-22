From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silent microphone
Date: Mon, 22 May 2017 14:07:30 +0000
Message-ID: <25993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25993
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am using pulseaudio, audio output works but input doesn't.
Microphones are detected (running as shown by `pacmd list-source`), source selected, channels aren't muted, volume up.
I don't really know how to check if it comes from pulseaudio or not actually and don't know what kind of information I should provide here.

### Steps to reproduce

```nix
hardware.pulseaudio = {                                                        
  enable = true;
  support32Bit = true;
};
```

## Technical details

* System: 17.03.1188.9fd6417e27 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1188.9fd6417e27"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25993
