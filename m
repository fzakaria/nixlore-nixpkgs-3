From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.* should use bundled JRE and not system JRE
Date: Wed, 05 Apr 2017 01:09:35 +0000
Message-ID: <23115.c291696634@nixpkgs.nixlore.dev>
In-Reply-To: <23115@nixpkgs.nixlore.dev>
References: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115#issuecomment-291696634
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes more sense to ignore the bundled JRE and instead add a new package `pkgs/development/compilers/intellij-jdk`.

https://bintray.com/jetbrains/intellij-jdk
