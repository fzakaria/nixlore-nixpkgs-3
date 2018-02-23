From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: 1.10.0 -> 1.15.1
Date: Fri, 23 Feb 2018 04:00:21 +0000
Message-ID: <35341.c367903311@nixpkgs.nixlore.dev>
In-Reply-To: <35341@nixpkgs.nixlore.dev>
References: <35341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35341#issuecomment-367903311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35341&attempt_id=9de40254-3513-45bf-8cf8-1b564bf7e093)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1
patching script interpreter paths in /nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1
/nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/timetrap: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/bin/dev_t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/bin/ruby"
/nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1/lib/ruby/gems/2.4.0/gems/timetrap-1.15.1/completions/bash/timetrap-autocomplete.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-ruby2.4.3-timetrap-1.15.1.drv-0 in /nix/store/gygp1m5xbg8fp0w3vgm5mvkfjpn31hn0-ruby2.4.3-timetrap-1.15.1...
building path(s) ‘/nix/store/rw15v3rnlsha38wzqbp6j9rmxha4bppr-timetrap-1.15.1’
created 23 symlinks in user environment
/nix/store/rw15v3rnlsha38wzqbp6j9rmxha4bppr-timetrap-1.15.1
```
