From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pithos
Date: Sat, 26 Sep 2015 18:23:50 +0000
Message-ID: <10004.c143478083@nixpkgs.nixlore.dev>
In-Reply-To: <10004@nixpkgs.nixlore.dev>
References: <10004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10004#issuecomment-143478083
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lowfatcomputing @obadz Instead of manually call `wrapProgram` you should use the [wrapGAppsHook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh). I've already fixed this: 93adb22c6faaaa3100882409daf11877ea672885 (also a few other nitpicks, see current file in master branch)

Thanks for your contribution!
