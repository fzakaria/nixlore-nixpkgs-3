From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.DBDPg: Not possible to override PostgreSQL version
Date: Fri, 04 Apr 2014 01:48:24 +0000
Message-ID: <1102.c39524703@nixpkgs.nixlore.dev>
In-Reply-To: <1102@nixpkgs.nixlore.dev>
References: <1102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1102#issuecomment-39524703
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think you misunderstand how `__overrides` works. If you override `DBDPg` it should work fine (the `postgresql` override didn't work because `postgresql` is defined in the `all-packages` set, not the `perl-packages` set). Please feel free to reopen if there's still an issue here.
