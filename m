From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Added an option to set default systemd.exec config
Date: Fri, 11 Nov 2016 09:46:44 +0000
Message-ID: <20335.c259920539@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259920539
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should add options that really cannot be used correctly. If you want to experiment with `NoNewPrivileges`, you can just change your local Nixpkgs tree, of course.

This option could be useful if it's marked with `internal = true` to implement distro-wide defaults. But it should not be exposed to users.
