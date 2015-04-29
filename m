From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over 2 weeks
Date: Wed, 29 Apr 2015 15:42:29 +0000
Message-ID: <7589.c97474865@nixpkgs.nixlore.dev>
In-Reply-To: <7589@nixpkgs.nixlore.dev>
References: <7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-97474865
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it has, recent `nixos-install` changes broke the tests:
```
machine# setting root password...
machine# Enter new UNIX password: Retype new UNIX password: passwd: Authentication information cannot be recovered
machine# passwd: password unchanged
machine: exit status 10
machine: output: 
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 10)
command `nixos-install < /dev/null >&2' did not succeed (exit code 10)
```
