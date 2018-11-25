From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: wrap git-credential-netrc to set PERL5LIB
Date: Sun, 25 Nov 2018 00:12:58 +0000
Message-ID: <50992.c441405379@nixpkgs.nixlore.dev>
In-Reply-To: <50992@nixpkgs.nixlore.dev>
References: <50992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50992#issuecomment-441405379
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When basing the diff off the `staging` branch, I'm getting this error when trying to install using the local clone: `trace: version 19.03.git.6f2475f does not appear in name nixos-version`

Full output: https://gist.github.com/cyounkins/4d8c4ced79742c47d01586078f00dbea

Am I doing something stupid? I'm doing pretty much what is in https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages

Edit: seems related to this commit https://github.com/NixOS/nixpkgs/commit/320c9c10de8489604c459127079f59a3ef4d8475
