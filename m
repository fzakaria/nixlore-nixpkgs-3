From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 24 Dec 2016 11:01:43 +0000
Message-ID: <19047.c269079760@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-269079760
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Anything related to grsecurity is security-related.

A rewrite into a compiled language means that a setuid wrapper can be created, which means I don't have to run shit as root.
