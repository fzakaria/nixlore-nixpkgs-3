From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudoku: init at 1.6.1
Date: Wed, 30 Dec 2026 14:56:48 +0000
Message-ID: <501608.c8224831875@nixpkgs.nixlore.dev>
In-Reply-To: <501608@nixpkgs.nixlore.dev>
References: <501608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501608#issuecomment-8224831875
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR adds two packages (two or more: `sudoku` and at least one `python<version>Packages.sudoku-engine` [^1]).

IIUC each package should have its own "init at" commit (that, or, if it's not intended for general use, `sudoku-engine` could be built as part of `sudoku` only).

Also, there are no maintainers listed for the new packages... did you forget to add yourself or is nobody gonna maintain this?

[^1]: IDK much about python so IDK what determines `<version>`, sorry.
