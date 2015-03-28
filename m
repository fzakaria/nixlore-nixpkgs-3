From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix `bind` broken build
Date: Sat, 28 Mar 2015 15:00:45 +0000
Message-ID: <7000.c87241133@nixpkgs.nixlore.dev>
In-Reply-To: <7000@nixpkgs.nixlore.dev>
References: <7000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7000#issuecomment-87241133
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use `bind` but I did a little searching to see what JSON support might mean. It looks like the statistics server can use it to return JSON results:

ftp://ftp.isc.org/isc/bind9/cur/9.10/doc/arm/Bv9ARM.pdf
https://www.isc.org/blogs/bind-9-10-statistics-troubleshooting-and-zone-configuration/

"JSON is significantly faster than XML, but is not supported yet on Windows."
