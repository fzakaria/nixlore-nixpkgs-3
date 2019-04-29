From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Mon, 29 Apr 2019 10:34:38 +0000
Message-ID: <56265.c487531657@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487531657
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt thanks for bringing this up. I did what I thought was a reasonable amount of testing on this but didn't have this issue yet. All of the services I modified that had nixos tests passed. I will have to try and find some time to dig into the nixos code so I can understand the details of why this isn't consistently broken, or why the tests I ran passed.

Do you have any thoughts on the possible consequences of adding a `before` to `systemd-tmpfiles-setup.service`? From my perspective that sounds like a nice solution.
