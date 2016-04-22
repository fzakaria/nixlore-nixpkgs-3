From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode
Date: Fri, 22 Apr 2016 15:10:05 +0000
Message-ID: <14891.c213467270@nixpkgs.nixlore.dev>
In-Reply-To: <14891@nixpkgs.nixlore.dev>
References: <14891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14891#issuecomment-213467270
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I would still be using Brackets instead of VS Code if it weren't for its awful build process (want a release build? We'll simply force you to run tests first, which of course require half of npmjs.org as dependencies, plus webkit because why not. Oh, and here's a 4 years old libcef we link against that works on no modern distro :scream:).
