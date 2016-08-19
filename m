From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciinema: init at 1.3.0
Date: Fri, 19 Aug 2016 12:37:52 +0000
Message-ID: <17807.c241007093@nixpkgs.nixlore.dev>
In-Reply-To: <17807@nixpkgs.nixlore.dev>
References: <17807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17807#issuecomment-241007093
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.  I didn't realize it'd be best to replace the existing asciinema package.  I thought there might be a use for someone wanting to install the Go version instead of the Python version.

Do standalone Python applications typically not belong in `python-packages.nix`?
