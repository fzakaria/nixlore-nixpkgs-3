From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Thu, 07 Jun 2018 02:14:37 +0000
Message-ID: <41589.c395270695@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395270695
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That shouldn't be too hard if it's not being used anywhere else. Just set:

I don't understand. The unwrapped version cannot be used outside of nixpkgs since it doesn't have the c++ standard library, so that wouldn't help? Do you mean nixpkgs should use the unwrapped one everywhere, and then we can make the wrapped one work outside of nixpkgs?

I'm confused what the wrapping is for now if it's not to make it work outside of nixpkgs?
