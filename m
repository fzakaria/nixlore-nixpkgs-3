From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Fri, 04 Aug 2017 08:20:05 +0000
Message-ID: <27923.c320188198@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-320188198
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use ``wine`` instead jdk for i686 -- for first is most usable 32bit app for x86-64 users, for second is also build most common useable libraries.
