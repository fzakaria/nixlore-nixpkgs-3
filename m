From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoc: add missing dependencies
Date: Mon, 30 Sep 2013 19:49:29 +0000
Message-ID: <1025.c25398397@nixpkgs.nixlore.dev>
In-Reply-To: <1025@nixpkgs.nixlore.dev>
References: <1025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1025#issuecomment-25398397
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: How do you suggest we handle these dependencies? The fact that dblatex depends on inkscape is not something I can change :-)

My goal for this patchset was to fix unspecified dependencies so that it'd be possible to use all the document output formats supported by asciidoc.

Is the size increase something that bothers you in general, or is it something specific like in terms of bootstrapping footprint for nixos? I know the manual is written in docbook, but I don't know exactly what tools you use to build it.

Like I said in the message above, we can add asciidocLight/Full attributes, and similar for dblatex, if that is to your liking.
