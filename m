From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.13.0 -> 0.14.2
Date: Fri, 29 Jun 2018 20:25:43 +0000
Message-ID: <42625.c401464771@nixpkgs.nixlore.dev>
In-Reply-To: <42625@nixpkgs.nixlore.dev>
References: <42625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42625#issuecomment-401464771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42625&attempt_id=cc89a71e-c09e-49ed-bc79-3693cabf221f)

Attempted: streamlink

Partial log (click to expand)
```
test_stream_open_video_only (tests.streams.test_dash.TestDASHStream) ... ok
test_duplicate_rep_id (tests.streams.test_dash.TestDASHStreamWorker) ... ok
test_dynamic_reload (tests.streams.test_dash.TestDASHStreamWorker) ... ok
test_static (tests.streams.test_dash.TestDASHStreamWorker) ... ok

----------------------------------------------------------------------
Ran 545 tests in 53.321s

OK (skipped=20)
/nix/store/ih505557l34fb5hd5d3p2z53q6xpy3a8-streamlink-0.14.2
```
