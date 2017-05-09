From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gephi: garbled text
Date: Tue, 09 May 2017 10:08:27 +0000
Message-ID: <25639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25639
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Text in Gephi is garbled
![gephi](https://cloud.githubusercontent.com/assets/10587952/25845910/13311858-34b0-11e7-9f67-c0ccc1d1b5df.png)

This is on my Fedora 25 system. I do notice the following warnings when starting Gephi:

libEGL warning: DRI2: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libEGL warning: DRI2: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libEGL warning: DRI2: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
libEGL warning: DRI2: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libEGL warning: DRI2: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libEGL warning: DRI2: failed to open swrast (search paths /run/opengl-driver/lib/dri)

### Steps to reproduce

1. install Fedora 25
2. build gephi
3. run gephi


## Technical details

LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID:	Fedora
Description:	Fedora release 25 (Twenty Five)
Release:	25
Codename:	TwentyFive

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25639
