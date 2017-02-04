From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Sat, 04 Feb 2017 12:20:45 +0000
Message-ID: <22175.c277441754@nixpkgs.nixlore.dev>
In-Reply-To: <22175@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#issuecomment-277441754
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while, but here's yet another version that explicitly uses `bash ./configure` to avoid the `set -o pipefail` error with a POSIX shell.

I removed the unnecessary `environment.systemPackages` definition too.
