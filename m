From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.125 -> 5.127
Date: Fri, 17 Aug 2018 13:53:22 +0000
Message-ID: <45261.c413873131@nixpkgs.nixlore.dev>
In-Reply-To: <45261@nixpkgs.nixlore.dev>
References: <45261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45261#issuecomment-413873131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45261&attempt_id=3b96314f-b11e-487c-94d8-bceea118d10f)

Attempted: byobu

Partial log (click to expand)
```
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/color: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/cpu_temp: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/cpu_freq: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/cpu_count: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/battery: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/arch: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/lib/byobu/apport: interpreter directive changed from "/bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127...
/nix/store/r1yk1ka9ix9p4sz1v38wfapxnzryhxz7-byobu-5.127
```
