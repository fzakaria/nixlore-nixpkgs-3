From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cuckoo Sandbox module tracking issue (WIP)
Date: Tue, 06 Oct 2020 19:22:46 +0000
Message-ID: <56975.c704501631@nixpkgs.nixlore.dev>
In-Reply-To: <56975@nixpkgs.nixlore.dev>
References: <56975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56975#issuecomment-704501631
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped @volth @FRidh @jonringer 

I'm not sure how big of a draw Cuckoo Sandbox would be (see also #81418), but I stumbled on the project and this issue while looking for a cross-platform macOS+Linux sandbox solution.

It's too heavy for my use case, but I wanted to call it out because I've noticed work in other issues towards dropping the Python 2.7 package set and it looks like Cuckoo Sandbox still depends on Python 2.7. 

FWIW, their [blog post about the 2.0.7 release](https://cuckoosandbox.org/blog/207-interim-release) mentions ongoing work to update dependencies for 3.x compatibility.
