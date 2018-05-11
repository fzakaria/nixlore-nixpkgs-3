From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.10.0 -> 0.12.1
Date: Fri, 11 May 2018 07:04:03 +0000
Message-ID: <40318.c388279527@nixpkgs.nixlore.dev>
In-Reply-To: <40318@nixpkgs.nixlore.dev>
References: <40318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40318#issuecomment-388279527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40318&attempt_id=04130d85-239c-48f6-8c74-3ef4fada6573)

Attempted: streamlink

Partial log (click to expand)
```
test_read_timeout (tests.test_buffer.TestRingBuffer) ... ok
test_resize (tests.test_buffer.TestRingBuffer) ... ok
test_write (tests.test_buffer.TestRingBuffer) ... ok
test_write_after_close (tests.test_buffer.TestRingBuffer) ... ok

----------------------------------------------------------------------
Ran 424 tests in 25.322s

OK (skipped=20)
/nix/store/g54xcbvpai9qwf873irdib6kfzk5hbxz-streamlink-0.12.1
```
