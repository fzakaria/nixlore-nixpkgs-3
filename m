From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Racket package improvements
Date: Mon, 25 Jan 2016 17:18:23 +0000
Message-ID: <12611.c174591313@nixpkgs.nixlore.dev>
In-Reply-To: <12611@nixpkgs.nixlore.dev>
References: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611#issuecomment-174591313
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henrytill I'm not really proficient enough with NixOs yet to add parameters or options, I just started using it yesterday :) . If you can point me to an example, I can try to follow it.

Concerning the presence of a nightly version, Racket follows a rapid development cycle, and offers nightly builds packaged as `.sh` installers (my code doesn't run on the latest stable build, for example, I'm using extensions present only in the nightlies). Sadly, they don't work too well with nix-os (yet), I submited a PR to fix one of the issues, but there might be others. I thought packaging a source version would give a quicker solution to start with.
