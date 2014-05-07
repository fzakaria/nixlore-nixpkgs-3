From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake complains with "sh: ps: command not found" in Nix on darwin
Date: Wed, 07 May 2014 21:09:09 +0000
Message-ID: <2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2561
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake seems to use ps command internally, but looks like CMake in nix on darwin can not find ps command, so it complains with message "sh: ps: command not found." (very many times)  Although this does not seem to harm build, it is desirable if this can be solved quite easily by some simple patch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2561
