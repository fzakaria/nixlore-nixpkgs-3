From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm appears to have a dependency on accounts service
Date: Wed, 29 Apr 2015 16:34:26 +0000
Message-ID: <7621.c97493025@nixpkgs.nixlore.dev>
In-Reply-To: <7621@nixpkgs.nixlore.dev>
References: <7621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7621#issuecomment-97493025
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really annoying to always enable account service because it breaks the
ability to hide users
On Apr 29, 2015 9:33 AM, "William Kennington" william@wkennington.com
wrote:

> Well, it's an optional runtime dependency unless you are using gnome and
> it changes the behavior of how lightdm registers users to its interface and
> sets up portraits. You don't have to enable it, but there is no way to get
> rid of the warning.
> On Apr 29, 2015 1:20 AM, "lethalman" notifications@github.com wrote:
> 
> > @wkennington https://github.com/wkennington maybe this new version has
> > changed some requirement. On fedora it's clear it depends on
> > accountsservice:
> > http://pkgs.fedoraproject.org/cgit/lightdm.git/tree/lightdm.spec#n57
> > 
> > Also accountsservice is not a gnome thing.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/7621#issuecomment-97349938.
