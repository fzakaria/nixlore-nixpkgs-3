From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 12:19:44 +0000
Message-ID: <21398.c269120343@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#issuecomment-269120343
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Test status
I will fill this out as I verify each package.

|                     	| Python27 	| Python33 	| Python34 	| Python35 	| Python36 	|
|---------------------	|----------	|----------	|----------	|----------	|----------	|
| requests-unixsocket+/++ 	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
| ~~pysigset~~**            	|
- [ ]      	|
- [ ]      	|
- [ ]      	|
- [ ]      	|
- [ ]      	|
| blessed+/++             	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
| __Flask-RESTful__       	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
| __aniso8601__           	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
| scruffington***        	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
| voltron++             	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|
- [x]      	|

~~\* Tests not found~~
\** No tests present
\*** [First run only](https://github.com/snare/scruffy/issues/15)
\+
```
______ ERROR collecting dist/tmpbuild/blessed/blessed/tests/test_wrap.py _______
import file mismatch:
imported module 'blessed.tests.test_wrap' has this __file__ attribute:
  /tmp/nix-build-python3.6-blessed-1.14.1.drv-0/blessed-1.14.1/blessed/tests/test_wrap.py
which is not the same as the test file we want to collect:
  /tmp/nix-build-python3.6-blessed-1.14.1.drv-0/blessed-1.14.1/dist/tmpbuild/blessed/blessed/tests/test_wrap.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
```
\++ fails
__bold__ All testing and OK
