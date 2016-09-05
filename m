From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdbuild: init at 3.1
Date: Mon, 05 Sep 2016 16:36:46 +0000
Message-ID: <18069.c244783261@nixpkgs.nixlore.dev>
In-Reply-To: <18069@nixpkgs.nixlore.dev>
References: <18069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18069#issuecomment-244783261
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

false negative:

```
/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/nashorn/src/jdk/nashorn/api/scripting/AbstractJSObject.java:198: warning - @implSpec is an unknown tag.
1 warning
16 warnings
make: *** [/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00//make/Main.gmk:160: docs-only] Error 2
builder for â€˜/nix/store/dsmzqy9j069c2imsdynrvsr02n9jd510-openjdk-8u122b00.drvâ€™ failed with exit code 2
cannot build derivation â€˜/nix/store/mc42zza5nwnhrihf96v7yg0bblal5qpf-jing-20091111.drvâ€™: 1 dependencies couldn't be built
cannot build derivation â€˜/nix/store/gmy8pwqfac8n8h3ban93iivssdsqz7ld-nixpkgs-manual.drvâ€™: 1 dependencies couldn't be built
[31;1merror:[0m build of â€˜/nix/store/gmy8pwqfac8n8h3ban93iivssdsqz7ld-nixpkgs-manual.drvâ€™ failed
```
