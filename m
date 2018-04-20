From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Fri, 20 Apr 2018 17:37:46 +0000
Message-ID: <38918.c383169373@nixpkgs.nixlore.dev>
In-Reply-To: <38918@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#issuecomment-383169373
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 3 different things in this pr: remove some Perl deps, make a skin optional, and then use it by default.

I'm not sure what is due to what; if this other skin allows dropping Perl deps I'm all for making it the default, even in the gitweb package.
