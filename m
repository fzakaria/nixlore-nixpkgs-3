From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bviplus: Does not build
Date: Fri, 06 May 2016 14:36:25 +0000
Message-ID: <15270.c217457347@nixpkgs.nixlore.dev>
In-Reply-To: <15270@nixpkgs.nixlore.dev>
References: <15270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15270#issuecomment-217457347
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be due to new inline semantics. Similar issues have been fixed by either `-fgnu89-inline` or specifying a pre C11 std.
