From: "mostafahussein" <mostafahussein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 81.0.4044.138 -> 83.0.4103.61
Date: Wed, 20 May 2020 09:01:11 +0000
Message-ID: <88206.c631342567@nixpkgs.nixlore.dev>
In-Reply-To: <88206@nixpkgs.nixlore.dev>
References: <88206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88206#issuecomment-631342567
X-GitHub-Login: mostafahussein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes a lot of time in these steps:
```
ninja: Entering directory `out/Release'
[1406/1406] LINK ./mksnapshot_without_compiler.stampdtp.stamp.stamporm_v8.oKKable.o
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
```
it took 2 hours until now and I am still waiting
Also, the process itself needs a lot of disk space until now it took more than 4GB which is not normal for installing an application. Is there a better way to follow in order to install the latest version of chromium?

I am using the latest version of the OS itself with the latest kernel
