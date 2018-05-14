From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nice to have: spectre checker as a module
Date: Mon, 14 May 2018 18:51:44 +0000
Message-ID: <40515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40515
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
spectre checker requires one to load the `cpuid` module for best results. If spectre checker would be a module, users wouldn't need to know that. 

Similar for the requirement to have readelf (binutils package) available, which is a missing dependency of the spectre checker script.

Preferred interface is the standard `programs.spectre*.enable = true;` interface
 
I already have this working on my machine, so this is just a "nice to have"-thing. 

## Technical details

Applies to 18.03 and `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40515
