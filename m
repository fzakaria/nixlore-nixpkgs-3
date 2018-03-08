From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.1 -> 2.4.3
Date: Thu, 08 Mar 2018 22:56:33 +0000
Message-ID: <36578.c371653623@nixpkgs.nixlore.dev>
In-Reply-To: <36578@nixpkgs.nixlore.dev>
References: <36578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36578#issuecomment-371653623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36578&attempt_id=3f4e4b24-889b-4d8e-8201-88db6d052fc2)

Partial log (click to expand)
```
source root is graylog-2.4.3
setting SOURCE_DATE_EPOCH to timestamp 1516832043 of file graylog-2.4.3/plugin/graylog-plugin-threatintel-2.4.3.jar
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/lkmikh83v0j9gp217sx8dhvl17cfyd9h-graylog-2.4.3
/nix/store/lkmikh83v0j9gp217sx8dhvl17cfyd9h-graylog-2.4.3/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/lkmikh83v0j9gp217sx8dhvl17cfyd9h-graylog-2.4.3
```
