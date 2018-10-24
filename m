From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.celery: 4.2.0 -> 4.2.1
Date: Wed, 24 Oct 2018 17:08:43 +0000
Message-ID: <49049.c432745481@nixpkgs.nixlore.dev>
In-Reply-To: <49049@nixpkgs.nixlore.dev>
References: <49049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49049#issuecomment-432745481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49049&attempt_id=1567c806-3e6a-42f7-8dea-abfeb034e1fd)

Attempted: python36Packages.celery

Partial log (click to expand)
```
    File "/build/celery-4.2.1/celery/app/trace.py", line 362, in trace_task
      'Task keyword arguments is not a mapping')
  celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

    exc, exc_info.traceback)))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
=========== 2219 passed, 167 skipped, 25 warnings in 106.47 seconds ============
pytestcachePhase
/nix/store/ln15h8si6cpri4g45vjr1s3dzbsr5l9k-python3.6-celery-4.2.1
```
