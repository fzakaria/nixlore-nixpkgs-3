From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: init at 1.12.0
Date: Tue, 22 May 2018 10:14:34 +0000
Message-ID: <40757.c390938538@nixpkgs.nixlore.dev>
In-Reply-To: <40757@nixpkgs.nixlore.dev>
References: <40757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40757#issuecomment-390938538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

You'll probably have to set
```
checkPhase = ''
  py.test
'';
```
