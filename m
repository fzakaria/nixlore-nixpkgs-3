From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jmeter: 3.3 -> 4.0
Date: Tue, 27 Feb 2018 03:33:55 +0000
Message-ID: <35734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35734
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/create-rmi-keystore.sh -h` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/create-rmi-keystore.sh --help` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/create-rmi-keystore.sh help` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter -h` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter --help` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter -v` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter --version` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter -h` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter --help` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server -h` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server --help` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server -v` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server --version` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server -h` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter-server --help` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh -h` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh --help` got 0 exit code
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh -v` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh --version` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh -h` and found version 4.0
- ran `/nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0/bin/jmeter.sh --help` and found version 4.0
- found 4.0 with grep in /nix/store/gbh1xvar82dcrjq2q8wy34bd3mzvvrsp-jmeter-4.0

cc "@garbas"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35734
base-commit: d7f97c7921b80167b0abfc23464f5b5f77fee07a
