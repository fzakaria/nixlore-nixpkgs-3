From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert jack2 to release v1.9.10
Date: Thu, 03 Sep 2015 18:21:25 +0000
Message-ID: <9635.c137533870@nixpkgs.nixlore.dev>
In-Reply-To: <9635@nixpkgs.nixlore.dev>
References: <9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9635#issuecomment-137533870
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine, will merge.

On Thu, Sep 3, 2015, 09:15 William Kennington william@wkennington.com
wrote:

> Ack, I'll test this soon.
> 
> On Thu, Sep 3, 2015, 05:27 goibhniu notifications@github.com wrote:
> 
> > As discussed in #9470 https://github.com/NixOS/nixpkgs/issues/9470,
> > this reverts jack2 from a git snapshot to the current stable release and
> > 
> > ## includes a patch (from debian) to fix compilation with gcc5.
> > 
> > You can view, comment on, or merge this pull request online at:
> > 
> >   https://github.com/NixOS/nixpkgs/pull/9635
> > Commit Summary
> > - Revert "jack2: 1.9.10 -> 2015-06-02"
> > - mednafen: fix src url (sourceforge -> mednafen.fobby.net)
> > - Merge branch 'master' into jack-stable
> > - jack2: apply patch to fix build with gcc5
> > 
> > File Changes
> > - _M_ pkgs/misc/jackaudio/default.nix
> >   https://github.com/NixOS/nixpkgs/pull/9635/files#diff-0 (10)
> > - _A_ pkgs/misc/jackaudio/jack-gcc5.patch
> >   https://github.com/NixOS/nixpkgs/pull/9635/files#diff-1 (26)
> > 
> > Patch Links:
> > - https://github.com/NixOS/nixpkgs/pull/9635.patch
> > - https://github.com/NixOS/nixpkgs/pull/9635.diff
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/9635.
