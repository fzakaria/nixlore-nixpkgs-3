From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 05 Sep 2020 14:00:28 +0000
Message-ID: <72964.c687615419@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687615419
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems https://github.com/NixOS/nixpkgs/pull/96515 from @khumba was closed due to black supporting `# fmt: off`.

@Ma27 I assume best plan forward would be proposing a PR switching from black to another linter, configured as described above.
