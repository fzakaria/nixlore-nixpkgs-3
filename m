From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Wed, 11 Mar 2020 00:58:26 +0000
Message-ID: <82245.c597391101@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-597391101
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @Ericson2314.

It is possible this was introduced in either https://github.com/NixOS/nixpkgs/pull/80845 or https://github.com/NixOS/nixpkgs/pull/76349.

Also ping @jmininger and @matthewbauer, who did reviews on these issues.

-------------------------

Also, @alexpeits, if you'd like to look into this, I'm hoping the fix wouldn't be too tricky.
