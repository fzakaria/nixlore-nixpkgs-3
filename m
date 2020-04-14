From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Tue, 14 Apr 2020 12:33:37 +0000
Message-ID: <84673.c613415883@nixpkgs.nixlore.dev>
In-Reply-To: <84673@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#issuecomment-613415883
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there's no way I could even test this manually. Perhaps our other reviewer did this.

Me? I didn't test anything, I only looked at the diff and commit messages. I could run `nixpkgs-review pr` if that helps, but I guess whether stuff builds can also be tested by @GrahamcOfBorg, can't it?

The functionality of the build results I can't really test either, as I don't know the packaged applications. Maybe ping the respective package maintainers?
