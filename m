From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvn: Wrap mvnDebug for convenience
Date: Fri, 15 May 2020 15:56:03 +0000
Message-ID: <87894.r412771431@nixpkgs.nixlore.dev>
In-Reply-To: <87894@nixpkgs.nixlore.dev>
References: <87894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87894#pullrequestreview-412771431
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on NixOS x86_64
- [x] executables tested on NixOS x86_64
- [ ] all depending packages build: not all (marathon, mesos and chronos fail), but I believe mesos is currently broken anyway and I see no relation to this change

Reviewed-by: milibopp <milibopp@users.noreply.github.com>
