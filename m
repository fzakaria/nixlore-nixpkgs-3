From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get representatives for NixOS assigned to the OSS-Security "distros" mailing list
Date: Thu, 28 Apr 2016 12:48:32 +0000
Message-ID: <14819.c215412801@nixpkgs.nixlore.dev>
In-Reply-To: <14819@nixpkgs.nixlore.dev>
References: <14819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14819#issuecomment-215412801
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp We can push out `-small` updates requiring a full rebuild in < 3 hours. And in any case Hydra would have to rebuild _something_ (e.g. for a Glibc patch it will need to rebuild Glibc). So regardless of #10851, we need either a private Hydra instance, or some access control in Hydra. There was some interest at work in having private jobsets, so I may be able to spend some time implementing that.

Regarding our representatives, how about @copumpkin and @domenkozar? (It wasn't clear to me if @peti was volunteering himself.)
