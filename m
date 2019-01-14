From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DMD to provide libphobos2.so.x.y
Date: Mon, 14 Jan 2019 19:29:14 +0000
Message-ID: <53886.c454130977@nixpkgs.nixlore.dev>
In-Reply-To: <53886@nixpkgs.nixlore.dev>
References: <53886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53886#issuecomment-454130977
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect, thanks.

I don't think you really use dub from master. dub on master is at version 1.13.0, it's the newest version and doesn't have the problem I fixed on release-18.09.
At this stable branch dub is at 1.10.0.

Cherry picking needs to be done by someone with commit rights as I don't have write permissions to the repository.

@GrahamcOfBorg build dmd
