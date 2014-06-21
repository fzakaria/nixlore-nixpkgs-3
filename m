From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent behavior from XDG
Date: Sat, 21 Jun 2014 12:27:51 +0000
Message-ID: <3033.c46752426@nixpkgs.nixlore.dev>
In-Reply-To: <3033@nixpkgs.nixlore.dev>
References: <3033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3033#issuecomment-46752426
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to the timestamp of dirs staying at 1970? Perhaps we should
create a symlink on /run that points to the app shortcuts and update it
every time a profile changes...
On Jun 21, 2014 2:11 PM, "third3ye" notifications@github.com wrote:

> Yes, but I also seem to think that the icons that are stored in place on
> the taskbar are not updated as well. I'm forced to remove and re-add these
> icons.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3033#issuecomment-46752108.
