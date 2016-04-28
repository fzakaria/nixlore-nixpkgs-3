From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add default php.ini
Date: Thu, 28 Apr 2016 23:38:38 +0000
Message-ID: <15018.c215593644@nixpkgs.nixlore.dev>
In-Reply-To: <15018@nixpkgs.nixlore.dev>
References: <15018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15018#issuecomment-215593644
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, it's supposed to be overridden by the `PHPRC` envvar, but that's not exposed via the service interface. Then again, perhaps it's not something most people would care to do anyway.
