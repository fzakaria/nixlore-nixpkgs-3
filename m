From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Tue, 10 Jun 2014 13:14:24 +0000
Message-ID: <2884.c45611278@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45611278
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, I have that running now; I guess in a couple days we'll know.

On Tue, Jun 10, 2014 at 2:41 PM, lethalman notifications@github.com wrote:

> Note we have packaged upower 0.99, perhaps you could try
> services.upower.package = upower_99; and see if it solves your problem.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45607959.
