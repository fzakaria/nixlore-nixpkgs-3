From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:47:27 +0000
Message-ID: <50834.c441358865@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441358865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=57484bf0-0b6b-450f-9c25-6ad144020ce1)

Attempted: pyCA

Partial log (click to expand)
```
test_start_capture_recording_command_failure (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigkill (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigterm (tests.test_capture.TestPycaCapture) ... ok
test_run (tests.test_agentstate.TestPycaAgentState) ... ok

----------------------------------------------------------------------
Ran 33 tests in 4.951s

OK
/nix/store/cyvkrxicw8mi52j0glrqy60zl8vxh8nn-pyca-2.1
```
