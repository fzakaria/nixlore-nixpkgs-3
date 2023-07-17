From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add systemd unit boundBy option
Date: Mon, 17 Jul 2023 03:23:00 +0000
Message-ID: <43600.c1637322608@nixpkgs.nixlore.dev>
In-Reply-To: <43600@nixpkgs.nixlore.dev>
References: <43600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43600#issuecomment-1637322608
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this has been closed now but just in case someone else wanted to reopen it.

 `BoundBy` cant actually be defined in a unit file. From the [docs](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Mapping%20of%20unit%20properties%20to%20their%20inverses)
 
> Note: ConsistsOf=, BoundBy=, RequisiteOf=, ConflictedBy= are created implicitly along with their reverses and cannot be specified directly.
