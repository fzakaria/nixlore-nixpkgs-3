From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.121 -> 5.124
Date: Thu, 08 Mar 2018 15:40:31 +0000
Message-ID: <36480.c371525251@nixpkgs.nixlore.dev>
In-Reply-To: <36480@nixpkgs.nixlore.dev>
References: <36480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36480#issuecomment-371525251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36480&attempt_id=c100f367-f8f2-4ebe-92d7-e0db5e97d49f)

Partial log (click to expand)
```
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/time_binary: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/time_utc: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/trash: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/updates_available: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/uptime: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/users: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/whoami: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/lib/byobu/wifi_quality: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/yhdg11r4ck9bq95266sv5qywm623ga3a-byobu-5.124
```
