From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: Disable flaky test
Date: Sun, 09 Sep 2018 19:42:32 +0000
Message-ID: <46439.c419739786@nixpkgs.nixlore.dev>
In-Reply-To: <46439@nixpkgs.nixlore.dev>
References: <46439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46439#issuecomment-419739786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46439&attempt_id=3c0f678e-abc7-4c01-b886-5c07122a024d)

Attempted: python27Packages.joblib, python36Packages.joblib

Partial log (click to expand)
```
[DEBUG:MainProcess:Dummy-629] Interpreter shutting down. Waking up queue_manager_threads [(<Thread(QueueManagerThread, started daemon 123145362837504)>, <joblib.externals.loky.process_executor._ThreadWakeup instance at 0x109fdac20>)]
[DEBUG:MainProcess:QueueManagerThread] queue management thread shutting down
[DEBUG:MainProcess:QueueManagerThread] closing call_queue
[DEBUG:MainProcess:QueueManagerThread] telling queue thread to quit
[DEBUG:MainProcess:QueueManagerThread] joining processes
[DEBUG:MainProcess:QueueFeederThread] feeder thread got sentinel -- exiting
[DEBUG:MainProcess:QueueManagerThread] queue management thread clean shutdown of worker processes: []
[DEBUG:MainProcess:Dummy-629] running the remaining "atexit" finalizers
/nix/store/5a6r5ky4pgp6vjr8g348q788z51m2rg7-python2.7-joblib-0.12.3
/nix/store/w57vwlcn1jf51wacig5h0qmbqlp7zgzp-python3.6-joblib-0.12.3
```
