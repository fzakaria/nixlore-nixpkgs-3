From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: init at 1.9.0
Date: Sun, 14 Oct 2018 09:32:36 +0000
Message-ID: <44028.c429610042@nixpkgs.nixlore.dev>
In-Reply-To: <44028@nixpkgs.nixlore.dev>
References: <44028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44028#issuecomment-429610042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44028&attempt_id=ad3eafcc-4326-4535-96a3-8da86eccec63)

Attempted: airflow

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0/lib  /nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0/bin
patching script interpreter paths in /nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0
/nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0/lib/python2.7/site-packages/airflow/bin/airflow: interpreter directive changed from "/usr/bin/env python" to "/nix/store/zc814x9qlrfijn3pk176yrk0qcxpwqpc-python-2.7.15/bin/python"
checking for references to /build in /nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0...
wrapping `/nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0/bin/airflow'...
wrapping `/nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0/bin/.airflow-wrapped'...
/nix/store/jr2c41v2gma6r4c3svcxyk8k6lswsliv-python2.7-python2.7-apache-airflow-1.9.0
```
