From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding taskwarrior
Date: Thu, 11 Oct 2012 12:55:56 +0000
Message-ID: <144.c9338678@nixpkgs.nixlore.dev>
In-Reply-To: <144@nixpkgs.nixlore.dev>
References: <144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144#issuecomment-9338678
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Excerpts from viric's message of Thu Oct 11 08:29:56 +0200 2012:
> 
> > And /applications/misc/taskwarrior ?
> > Sorry, Lack of sleep.
> > Would you mind reviewing the changelog to find out whether an update
> > makes sense?
> > http://taskwarrior.org/projects/taskwarrior/wiki/Prior_versions
> > Eg 2.1.0 introduces
> - Support for the 'scheduled' date for a task, which represent the earliest
>   opportunity to work on a task.

Given that the old version did not build, I did a merge by putting new
epxression under the old name.
