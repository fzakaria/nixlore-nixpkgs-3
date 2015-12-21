From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.3.3 -> 3.3.9
Date: Mon, 21 Dec 2015 16:05:34 +0000
Message-ID: <11867.c166343132@nixpkgs.nixlore.dev>
In-Reply-To: <11867@nixpkgs.nixlore.dev>
References: <11867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11867#issuecomment-166343132
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could somebody help with this?

```
Building mesos-0.23.0.jar ...
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=192m; support was removed in 8.0
100  132M    0  132M    0     0   292k      0 --:--:--  0:07:45 --:--:--  173k[ERROR] Could not create local repository at /homeless-shelter/.m2/repository -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/LocalRepositoryNotAccessibleException
100  132M    0  132M    0     0   291k      0 --:--:--  0:07:46 --:--:--  140kMakefile:7394: recipe for target 'java/target/mesos-0.23.0.jar' failed
make[1]: *** [java/target/mesos-0.23.0.jar] Error 1
make[1]: Leaving directory '/tmp/nix-build-mesos-0.23.0.drv-0/mesos-0.23.0/src'
Makefile:667: recipe for target 'all-recursive' failed
make: *** [all-recursive] Error 1
builder for ‘/nix/store/8v48flcwx57s9sp1gkdlzpfz8pq3axk9-mesos-0.23.0.drv’ failed with exit code 2
killing process 3482
error: build of ‘/nix/store/8v48flcwx57s9sp1gkdlzpfz8pq3axk9-mesos-0.23.0.drv’ failed
The invocation of "nix-build -A maven -A spark -A mesos -A marathon /home/travis/.nox/nixpkgs" failed
The command "./maintainers/scripts/travis-nox-review-pr.sh build" exited with 1.
Done. Your build exited with 1.
```
