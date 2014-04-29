From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Tue, 29 Apr 2014 14:55:31 +0000
Message-ID: <2447.c41686428@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41686428
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official time zone database is normally updated around 5-10 times a year. See here: ftp://ftp.iana.org/tz/releases/

In Nixpkgs it was updated two times since its appearance in September 2012.
