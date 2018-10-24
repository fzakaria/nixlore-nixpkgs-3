From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.celery: 4.2.0 -> 4.2.1
Date: Wed, 24 Oct 2018 17:09:30 +0000
Message-ID: <49049.c432745834@nixpkgs.nixlore.dev>
In-Reply-To: <49049@nixpkgs.nixlore.dev>
References: <49049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49049#issuecomment-432745834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49049&attempt_id=aa3dd640-59f8-41e9-b465-8fe72ae50cf4)

Attempted: python36Packages.celery

Partial log (click to expand)
```
    File "/private/tmp/nix-build-python3.6-celery-4.2.1.drv-0/celery-4.2.1/celery/app/trace.py", line 362, in trace_task
      'Task keyword arguments is not a mapping')
  celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

    exc, exc_info.traceback)))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============ 2219 passed, 167 skipped, 25 warnings in 38.38 seconds ============
pytestcachePhase
/nix/store/8dvx1jribh79kn7lkfqgd9xx0h1p16gv-python3.6-celery-4.2.1
```
