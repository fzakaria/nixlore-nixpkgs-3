From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 00:54:45 +0000
Message-ID: <25620.c300652465@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-300652465
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed two upstream GlusterFS bugs for this topic:

*  **errno used incorrectly or misleadingly in error messages** (https://bugzilla.redhat.com/show_bug.cgi?id=1449416)
* **glusterd-geo-rep.c doesn't log stderr on failure to execute subprocesses** (https://bugzilla.redhat.com/show_bug.cgi?id=1449861)
