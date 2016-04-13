From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils-2.2 couldn't be built
Date: Wed, 13 Apr 2016 00:04:43 +0000
Message-ID: <14606.c209157200@nixpkgs.nixlore.dev>
In-Reply-To: <14606@nixpkgs.nixlore.dev>
References: <14606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14606#issuecomment-209157200
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fallout from the gcc5 switch. A known upstream issue: https://lists.gnu.org/archive/html/bug-mailutils/2015-11/msg00007.html. From what I can tell it's due to cc now generating output that guile-snarfer is unable to deal with.
