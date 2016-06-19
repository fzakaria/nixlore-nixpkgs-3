From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Show bash backtrace on error
Date: Sun, 19 Jun 2016 13:01:12 +0000
Message-ID: <16315.c226996151@nixpkgs.nixlore.dev>
In-Reply-To: <16315@nixpkgs.nixlore.dev>
References: <16315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16315#issuecomment-226996151
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.. after compiling for all the night I figured that it's pretty much useless. We would have to re-structure the whole thing because bash doesn't show the backtrace withing a `eval`. Something we use pretty much all over the place.
