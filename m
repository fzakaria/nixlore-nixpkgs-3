From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Mon, 07 May 2018 16:04:01 +0000
Message-ID: <40046.c387114477@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-387114477
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This is a consequence of the native back compat hack that I did in https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914 which runs setup hooks too many times to ensure improperly categorized dependencies still get processed. It would be nice to remove this altogether.~~

https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914 is indeed problematic, but I think the next post has the real culprit.
