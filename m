From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Mon, 08 Jul 2019 20:23:57 +0000
Message-ID: <64457.c509377660@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509377660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru is there a particular reason you are invoking `ruby configure`? I think that manually invoking `configure` is being depreciated in the source tree. The README.md metions only invoking `./build.sh --prefix=/path/to/install/dir` as the preferred way to do this. (Note: I'm testing your above version now).
