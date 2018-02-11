From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] firefox branding
Date: Sun, 11 Feb 2018 11:58:39 +0000
Message-ID: <34838.c364746136@nixpkgs.nixlore.dev>
In-Reply-To: <34838@nixpkgs.nixlore.dev>
References: <34838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34838#issuecomment-364746136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34838&attempt_id=e5d62f65-cb8c-4e2d-815f-458e99389337)

Partial log (click to expand)
```
shrinking /nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr/lib/firefox-52.6.0/libmozsandbox.so
stripping (with flags -S) in /nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr/lib  /nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr/bin
patching script interpreter paths in /nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr
/nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr/lib/firefox-52.6.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lkjza0y2q0hqhklbn0a8wcxw6z5xyn7x-firefox-esr-unwrapped-52.6.0esr...
running install tests
Mozilla Firefox 52.6.0
building '/nix/store/0sz1fw0q5sksl5pfc7c4qpvlsxxnxznv-firefox-52.6.0esr.drv'...
/nix/store/ispanz1jkn17ya7941c7jijvm8s66520-firefox-58.0.1
/nix/store/2npfb8bhncjn01mwnaqssd85n5b62fli-firefox-52.6.0esr
```
