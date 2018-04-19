From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split up pkgs/development/libraries
Date: Thu, 19 Apr 2018 21:44:35 +0000
Message-ID: <39169.c382890396@nixpkgs.nixlore.dev>
In-Reply-To: <39169@nixpkgs.nixlore.dev>
References: <39169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39169#issuecomment-382890396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess hierarchy kind of makes sense for applications, for example, you might want to test something in a multiple WMs. For libraries, however, it is less useful, since you generally know the library you want to use and there are not multiple implementations (maybe `libc` is an exception). Actually, it might be even kind of annoying – I was typing `less p/d/l/colord` and then pressing `tab` key like crazy but the library just was not where I would expect it.
