From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.10 -> 4.0.0
Date: Mon, 15 Jul 2019 17:30:35 +0000
Message-ID: <64804.r261967328@nixpkgs.nixlore.dev>
In-Reply-To: <64804@nixpkgs.nixlore.dev>
References: <64804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64804#pullrequestreview-261967328
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binary works

not super familiar with this package, but running it I get (same behavior on master):
```
$ ./results/grails/bin/grails

ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation.
```
It might be nice to wrap this to a smart jre default

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
