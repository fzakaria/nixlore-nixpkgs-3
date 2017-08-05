From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.13 -> 1.37.16
Date: Sat, 05 Aug 2017 15:51:01 +0000
Message-ID: <27899.c320451102@nixpkgs.nixlore.dev>
In-Reply-To: <27899@nixpkgs.nixlore.dev>
References: <27899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27899#issuecomment-320451102
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry forgot to check it. I've only tested on MacOS but it works without problems:

```
nixpkgs $ nix-build -A emscripten
/nix/store/1jbcsd6m6dslaa0srf5snicsjw3m0agj-emscripten-1.37.16
nixpkgs $ ls /nix/store/1jbcsd6m6dslaa0srf5snicsjw3m0agj-emscripten-1.37.16
bin  share
```
