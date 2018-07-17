From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `pythonPackages.flask_cache`
Date: Tue, 17 Jul 2018 22:27:24 +0000
Message-ID: <43693.c405748579@nixpkgs.nixlore.dev>
In-Reply-To: <43693@nixpkgs.nixlore.dev>
References: <43693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43693#issuecomment-405748579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43693&attempt_id=c390a1cb-ff64-474e-87b4-db55b7a81646)

Attempted: python2.pkgs.graphite_api, python3.pkgs.graphite_api

Partial log (click to expand)
```
{"index_path": "/tmp/graphite-api-index", "total_entries": 0, "duration": 6.699562072753906e-05, "event": "search index reloaded"}
{"timezone": "UTC", "event": "configured timezone"}
.................................................................................................Fontconfig error: Cannot load default config file
......................
----------------------------------------------------------------------
Ran 119 tests in 2.716s

OK
/nix/store/62qirzzd1rnwnyy1smff29ff5lr47k6d-python2.7-graphite-api-1.0.1
/nix/store/3ym18y8z2vn19dk4kb7ns6k044zjc92f-python3.6-graphite-api-1.0.1
```
