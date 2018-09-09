From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: Disable flaky test
Date: Sun, 09 Sep 2018 20:41:15 +0000
Message-ID: <46439.c419743531@nixpkgs.nixlore.dev>
In-Reply-To: <46439@nixpkgs.nixlore.dev>
References: <46439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46439#issuecomment-419743531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46439&attempt_id=d2b4a469-6d8d-40c6-94da-8a7c2e9d2be3)

Attempted: python27Packages.joblib, python36Packages.joblib

Partial log (click to expand)
```
[DEBUG:MainProcess:QueueManagerThread] queue management thread shutting down
[DEBUG:MainProcess:QueueManagerThread] closing call_queue
[DEBUG:MainProcess:QueueManagerThread] telling queue thread to quit
[DEBUG:MainProcess:QueueManagerThread] joining processes
[DEBUG:MainProcess:QueueFeederThread] feeder thread got sentinel -- exiting
[DEBUG:MainProcess:QueueManagerThread] queue management thread clean shutdown of worker processes: []
[DEBUG:MainProcess:MainThread] running the remaining "atexit" finalizers
builder for '/nix/store/l5ahhln95v2r8axj200f293dcyh0x2cz-python3.6-joblib-0.12.3.drv' failed with exit code 1
building of '/nix/store/nr7zbg01303fn5av06a3q5fja1ip5cw7-python2.7-joblib-0.12.3.drv' timed out after 3600 seconds
error: build of '/nix/store/l5ahhln95v2r8axj200f293dcyh0x2cz-python3.6-joblib-0.12.3.drv', '/nix/store/nr7zbg01303fn5av06a3q5fja1ip5cw7-python2.7-joblib-0.12.3.drv' failed
```
