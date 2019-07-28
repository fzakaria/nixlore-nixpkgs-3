From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Sun, 28 Jul 2019 19:44:11 +0000
Message-ID: <64594.c515789477@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-515789477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I think I'd be alright with this if you made it with such an option like `staticIds` which when enabled will enforce static uid/gid's for all users/groups and do this static `/etc/{passwd,groups}` setup (and doesn't do it if it's disabled, to make it more predictable).
