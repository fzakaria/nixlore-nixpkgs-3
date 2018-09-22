From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prosody: use sqlite database
Date: Sat, 22 Sep 2018 20:26:28 +0000
Message-ID: <47185.c423770957@nixpkgs.nixlore.dev>
In-Reply-To: <47185@nixpkgs.nixlore.dev>
References: <47185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47185#issuecomment-423770957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47185&attempt_id=9025604b-3524-4584-9618-90e9b4c1fbe9)

Attempted: tests.prosody

Partial log (click to expand)
```
error: Attempt to end element "line" with "nest" tag at /nix/store/6la3my7rbnp247nwyhh2ym3v0l47d98j-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
Attempt to end element "line" with "nest" tag at /nix/store/6la3my7rbnp247nwyhh2ym3v0l47d98j-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
cleaning up
killing machine (pid 597)
Attempt to end element "line" with "logfile" tag at /nix/store/6la3my7rbnp247nwyhh2ym3v0l47d98j-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 27.
END failed--call queue aborted, <__ANONIO__> line 1080.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/glff0szjdzxb49bpa2kwlsf3fw01l5wl-vm-test-run-prosody.drv' failed with exit code 22
error: build of '/nix/store/glff0szjdzxb49bpa2kwlsf3fw01l5wl-vm-test-run-prosody.drv' failed
```
