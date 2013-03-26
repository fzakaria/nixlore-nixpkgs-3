From: "johnnyangle" <johnnyangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Tue, 26 Mar 2013 01:03:45 +0000
Message-ID: <386.c15435340@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15435340
X-GitHub-Login: johnnyangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 03/25/2013 10:01 AM, viric wrote:

> On Sun, Mar 24, 2013 at 04:45:41AM -0700, Vladimír Čunát wrote:
> 
> > Really proper solution can only by **disabling** access to unwanted
> > paths. On NixOS we don't have /usr, when building as a root one can
> > switch to nix using chroot builds. For the other cases, I know only the
> > dirty way through LD_PRELOADing some sandboxing libc wrapper.
> 
> I think that previously the rule has been that the package recipes
> shouldn't
> even try to look at /usr, whenever possible.
> 
> Maybe it's hard to achieve with perl, I don't know.
> 
> In any case, any user experiencing this problem has the best test case, to
> try to fix it. :) Feel free to modify the expression and submitting a
> patch.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15410004.

I'm interested, but I'm also very busy with college and work. I peeked 
at the documentation, but at this stage I barely know what a nix 
expression is. So it might be weeks or months before I have the time to 
figure it out.

If anybody has any suggestions as to a modification, I'd sure be glad to 
try it out on my "test case" Nix system, seeing as I can't do anything 
else with it. :|
