From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Thu, 22 Nov 2018 09:24:47 +0000
Message-ID: <50834.c440965882@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-440965882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=d0e63e9b-df8d-494e-a92d-9af96ec99610)

Attempted: pyCA

Partial log (click to expand)
```
test_start_capture_recording_command_failure (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigkill (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigterm (tests.test_capture.TestPycaCapture) ... ok
test_run (tests.test_agentstate.TestPycaAgentState) ... ok

----------------------------------------------------------------------
Ran 33 tests in 4.641s

OK
/nix/store/mcbcf2b715ka2581cnnd7ibd16w523j5-pyCA-2.1
```
