From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.celery: 4.2.0 -> 4.2.1
Date: Wed, 24 Oct 2018 17:07:48 +0000
Message-ID: <49049.c432745083@nixpkgs.nixlore.dev>
In-Reply-To: <49049@nixpkgs.nixlore.dev>
References: <49049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49049#issuecomment-432745083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49049&attempt_id=f1f6b609-df36-4739-9da9-9974ce06adbd)

Attempted: python36Packages.celery

Partial log (click to expand)
```
    File "/build/celery-4.2.1/celery/app/trace.py", line 362, in trace_task
      'Task keyword arguments is not a mapping')
  celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

    exc, exc_info.traceback)))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============ 2219 passed, 167 skipped, 25 warnings in 67.55 seconds ============
pytestcachePhase
/nix/store/bkpq0fqpmkrn1j236rh3f1jl9dyl9pnh-python3.6-celery-4.2.1
```
