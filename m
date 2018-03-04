From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 13:13:54 +0000
Message-ID: <36286.c370228571@nixpkgs.nixlore.dev>
In-Reply-To: <36286@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#issuecomment-370228571
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda yeah the tests are are missing in the pypi source, however building it using the github source, tests are run automatically. Would you still prefer to specify the checkPhase manually?
```
----------------------------------------------------------------------
Ran 292 tests in 0.920s

OK
```
