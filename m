From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sat, 13 Oct 2018 22:25:29 +0000
Message-ID: <47631.c429580305@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-429580305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=9a4d4604-d66b-4cd4-9f06-dd69742a1a87)

Attempted: python2Packages.peewee

Partial log (click to expand)
```
Ran 619 tests in 13.469s

OK (skipped=56)
Unable to import APSW extension tests, skipping.
Unable to import sqlite C extension tests, skipping.
Unable to import mysql-connector, skipping mysql_ext tests.
Unable to import postgres extension tests, skipping.
Unable to import SQLCipher extension tests, skipping.
Unable to import sqlite extension tests, skipping.
/nix/store/vh7s30lvvbv815m71iwprxn76z0l2syi-python2.7-peewee-3.7.0
```
