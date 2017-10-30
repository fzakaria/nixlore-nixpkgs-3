From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot change UI language in firefox and thunderbird
Date: Mon, 30 Oct 2017 11:59:57 +0000
Message-ID: <30962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30962
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can't add UI languages or new dictionaries to thunderbird.

### Steps to reproduce
Firefox: don't know how it is supposed to be changed.
Thunderbird:
1. Edit-> preferencs-> composition-> spelling-> Download More Dictionaries
2. On the opened site, search for your language (I tried german)  and try to install a dictionary or ui lang.
3. A: language pack: there is a note with a red, crossed through circle saying 'Works with Thunderbird 52.0 - 52.*' (I have earlybird 52.2.1). click on download. tab title changes to 'Loading ...' and a download dialog opens. i tried both: open with thunderbird and saving to disk. no matter what I do, the ui language stays the same.
3. B: dictionary: proceed like in 3A. still no way to change the dictionary language. (only english is offered)

## Technical details

* System: 17.03.1931.8b8977f9ff (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1931.8b8977f9ff"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30962
