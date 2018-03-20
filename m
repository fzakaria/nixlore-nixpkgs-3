From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Python fixes
Date: Tue, 20 Mar 2018 13:39:32 +0000
Message-ID: <37439.c374600723@nixpkgs.nixlore.dev>
In-Reply-To: <37439@nixpkgs.nixlore.dev>
References: <37439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37439#issuecomment-374600723
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like reviewboard version 2.5.1.1, which is in Nixpkgs, was released in 2015. If some maintainer still had an interest in reviewboard, they'd have updated it. So I vote for just removing it. ~Rbtools should then be removed as well.~
Rbtools can still be kept because it seems to be an API wrapper for reviewboard.
/cc rbtools maintainer @domenkozar
