From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add nginxModules.brotli
Date: Thu, 21 Jan 2016 17:58:46 +0000
Message-ID: <12525.c173654689@nixpkgs.nixlore.dev>
In-Reply-To: <12525@nixpkgs.nixlore.dev>
References: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525#issuecomment-173654689
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knupfer One thing that I've failed to mention -- if there is a `name` attribute where you can actually specify some version (e.g. `nginx-1.8.0`) we prefer to have dates of the source revision there. For example, if you use revision `123bcde` which was committed at 2015-12-24 for package `nginx`, the name would be `nginx-20151224`. This applies to `brotliUnstable` and `libbrotli`, but not to `nginxModules.brotli` since there is no place to specify a version there.
