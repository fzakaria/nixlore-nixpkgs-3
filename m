From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino: No GSettings schemas are installed on the system
Date: Wed, 04 Jan 2017 15:26:15 +0000
Message-ID: <21647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21647
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting the arduino IDE I get the following error and the program exits
```
Picked up JAVA_TOOL_OPTIONS: 

(java:9959): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
/home/bara/.nix-profile/bin/arduino: line 34:  9959 Trace/breakpoint trap   "$JAVA" "${JAVA_OPTIONS[@]}" processing.app.Base "$@"
```


### Steps to reproduce

```
nix-env -i arduino
arduino
```

## Technical details

* System: NixOS: ` 16.09.1229.f52eaf4 (Flounder)
* Nix version: 1.11.4
* Nixpkgs version:  16.09.1229.f52eaf4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21647
