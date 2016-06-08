From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: 2.4.6 -> 2.4.7
Date: Wed, 08 Jun 2016 14:05:42 +0000
Message-ID: <15951.c224599595@nixpkgs.nixlore.dev>
In-Reply-To: <15951@nixpkgs.nixlore.dev>
References: <15951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15951#issuecomment-224599595
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nfjinjing I think the error that was posted earlier was a symptom of a problem with travis that has since been resolved. Could you rebase ontop of master and force push it?

At any rate, fixing an error of that kind by using clang instead of gcc strikes me as an odd solution ...
