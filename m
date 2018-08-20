From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.7 -> 17.11.9-2
Date: Mon, 20 Aug 2018 13:11:17 +0000
Message-ID: <45375.c414311277@nixpkgs.nixlore.dev>
In-Reply-To: <45375@nixpkgs.nixlore.dev>
References: <45375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45375#issuecomment-414311277
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test runs flawlessly on my local machine. I suspect that the problem here is something else.
It looks like the VMs are failing to start up properly. No test routines from the perl script were even executed.

```
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
```
