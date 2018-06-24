From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.12.1 -> 0.13.0
Date: Sun, 24 Jun 2018 21:25:25 +0000
Message-ID: <42336.c399788785@nixpkgs.nixlore.dev>
In-Reply-To: <42336@nixpkgs.nixlore.dev>
References: <42336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42336#issuecomment-399788785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42336&attempt_id=c451c379-b740-418a-a6fc-15adc1b17e05)

Attempted: streamlink

Partial log (click to expand)
```
test_stream_open_video_audio (tests.streams.test_dash.TestDASHStream) ... ok
test_stream_open_video_only (tests.streams.test_dash.TestDASHStream) ... ok
test_dynamic_reload (tests.streams.test_dash.TestDASHStreamWorker) ... ok
test_static (tests.streams.test_dash.TestDASHStreamWorker) ... ok

----------------------------------------------------------------------
Ran 517 tests in 38.591s

OK (skipped=20)
/nix/store/k6y06kw1ngq6bb4kb34nv1bz2bxa9c3d-streamlink-0.13.0
```
