From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sat, 11 May 2019 21:43:01 +0000
Message-ID: <56265.c491546026@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491546026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt I added your example to the containers-imperative test, code is here: https://github.com/flokli/nixpkgs/tree/tmpfiles-test

I'm able to reproduce the issue on current master, for some reason not on #61321 - I guess something else is pulling in systemd-tmpfiles-setup.service, for foo.service.
