From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 16 Jul 2019 20:07:27 +0000
Message-ID: <64931.c511965781@nixpkgs.nixlore.dev>
In-Reply-To: <64931@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#issuecomment-511965781
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should have clarified: I work for Wire. The terms of use only govern Wire accounts (which is a prerequisite for using the Wire servers).
> The source code is not affected by them.

But it is not "terms of use"! The README actually calls them "restrictions" :-)

"Additionally, if you choose to build an Open Source App, certain restrictions apply"

I absolutely understand *why* you would want these restrictions as rogue code could interfere with your operations, but the way it is currently worded it reads on the client code and thus could be seen as a "further restriction" according to the license.

Personally I would move these restrictions to general terms and conditions and just terminate people's accounts if they don't comply with those rules. GPL3, section 6 would already allow you to do this:

"Access to a network may be denied when the modification itself materially and adversely affects the operation of the network or violates the rules and protocols for communication across the network."

It might be worthwhile to talk to an experienced open source lawyer. I would be more than happy to give some suggestions for various jurisdictions (Germany, Switzerland, Italy, Spain, UK, etc.)
