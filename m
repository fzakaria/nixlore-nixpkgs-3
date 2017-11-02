From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: platformio fails to upload
Date: Thu, 02 Nov 2017 15:16:52 +0000
Message-ID: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
platformio fails to upload to an arduino, due to a missing library.
`/home/$HOME/.platformio/packages/tool-avrdude/avrdude: error while loading shared libraries: libreadline.so.6: cannot open shared object file: No such file or directory`

### Steps to reproduce
+ Install platformio
+ initialize a project, make a sample main.c
+ `platformio run -t upload`.

## Technical details

* System: 17.09.1927.6a0a00d91e (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1927.6a0a00d91e" 
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31136
