From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: Disable flaky test
Date: Sun, 09 Sep 2018 19:44:35 +0000
Message-ID: <46439.c419739923@nixpkgs.nixlore.dev>
In-Reply-To: <46439@nixpkgs.nixlore.dev>
References: <46439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46439#issuecomment-419739923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46439&attempt_id=c882c599-3f86-495d-8e1a-0ec5d95058cb)

Attempted: python27Packages.joblib, python36Packages.joblib

Partial log (click to expand)
```
[DEBUG:MainProcess:MainThread] Interpreter shutting down. Waking up queue_manager_threads [(<Thread(QueueManagerThread, started daemon 140737211713280)>, <joblib.externals.loky.process_executor._ThreadWakeup object at 0x7fffedeb92b0>)]
[DEBUG:MainProcess:QueueManagerThread] queue management thread shutting down
[DEBUG:MainProcess:QueueManagerThread] closing call_queue
[DEBUG:MainProcess:QueueManagerThread] telling queue thread to quit
[DEBUG:MainProcess:QueueManagerThread] joining processes
[DEBUG:MainProcess:QueueFeederThread] feeder thread got sentinel -- exiting
[DEBUG:MainProcess:QueueManagerThread] queue management thread clean shutdown of worker processes: []
[DEBUG:MainProcess:MainThread] running the remaining "atexit" finalizers
/nix/store/v942qi4agqr17pvvrli0dszvykw077kv-python2.7-joblib-0.12.3
/nix/store/0xycb7bshdknckg2n1p2wv7rylxwp9l2-python3.6-joblib-0.12.3
```
