From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Fri, 15 May 2015 10:58:19 +0000
Message-ID: <7846.c102369321@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102369321
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other options for that one are isX8664 (6 capitalized is 6) or isX86-64 or
is-x86_64 (nix forging new ground with - in names)

On Fri, May 15, 2015 at 12:55 PM Wout Mertens wout.mertens@gmail.com
wrote:

> No we can also fix all the isx86_64 occurrences, and we can add aliases as
> well :)
> 
> On Fri, May 15, 2015 at 10:58 AM Vladimír Čunát notifications@github.com
> wrote:
> 
> > So, the situation is to choose any two from: consistency, camelCase rule,
> > and backward compatibility?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102325554.
