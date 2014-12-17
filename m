From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change default timezone to UTC.
Date: Wed, 17 Dec 2014 05:55:00 +0000
Message-ID: <5332.c67280469@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-67280469
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I'm maintaining a global fleet of servers, I'd rather have all
> timestamps be in UTC without DST changes, so that logs are correlated
> easily.

I agree that the default when noone cares should better be UTC.

I just commented to say that the old situation was not so bad as to 
require to specify all timezones relative to CET.
