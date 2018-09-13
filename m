From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 19:01:47 +0000
Message-ID: <46619.c421116329@nixpkgs.nixlore.dev>
In-Reply-To: <46619@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#issuecomment-421116329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46619&attempt_id=03ab42fd-01ea-4e85-bdbc-69f5b727abc5)

Attempted: papi

Partial log (click to expand)
```
shrinking /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/bin/papi_component_avail
shrinking /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/bin/papi_error_codes
shrinking /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/lib/libpapi.so.5.6.0.0
shrinking /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/lib/libpfm.so.4.8.0
gzipping man pages under /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/lib  /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0/bin
patching script interpreter paths in /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0
checking for references to /build in /nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0...
/nix/store/hxplylzp4bc8577g6pajlb6fy4y1siy6-papi-5.6.0
```
