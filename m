From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hmetis package
Date: Thu, 28 Jun 2018 22:17:48 +0000
Message-ID: <42745.r133037288@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745#pullrequestreview-133037288
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, the sources include a postscript manual and a user library `libhmetis.a`. The library would make sense to be installed in $out/lib.

And if you feel adventurous, you could try converting the manual to a man page, info page, and/or pdf. Then install that to $out/share/{man,info,doc}/hmetis :)
