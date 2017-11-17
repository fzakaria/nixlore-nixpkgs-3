From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.20.0 -> 1.21.0
Date: Fri, 17 Nov 2017 21:31:13 +0000
Message-ID: <31175.r77566926@nixpkgs.nixlore.dev>
In-Reply-To: <31175@nixpkgs.nixlore.dev>
References: <31175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31175#pullrequestreview-77566926
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
shrinking /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0/lib/firefox-57.0/libmozsandbox.so
shrinking /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0/lib/firefox-57.0/libmozavcodec.so
stripping (with flags -S) in /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0/lib  /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0/bin 
patching script interpreter paths in /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0
/nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0/lib/firefox-57.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-firefox-unwrapped-57.0.drv-0 in /nix/store/4q8x93zd34ivijg8v70pwkm5k2jsahvy-firefox-unwrapped-57.0...
running install tests
Mozilla Firefox 57.0
```

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
