From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package Citrix Receiver 13.1
Date: Wed, 14 Oct 2015 12:33:56 +0000
Message-ID: <8458.c148035901@nixpkgs.nixlore.dev>
In-Reply-To: <8458@nixpkgs.nixlore.dev>
References: <8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8458#issuecomment-148035901
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell, I didn't manage to resolve the double linked list runtime error unfortunately. If you have some free cycles to spend on this, one potential solution would be to request from citrix that provide a statically linked executable (like they used to). It would guarantee that we're using the same versions of the libraries than they are and that _could_ solve the problem. I would package that if they release it.
