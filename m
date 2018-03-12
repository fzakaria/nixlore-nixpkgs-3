From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 15:55:19 +0000
Message-ID: <36755.c372360523@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372360523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to give an example of why deleting history is bad: some of the branches that are proposed to be deleted were used to produce the results for published papers (e.g. `purity-test` is referenced in the ICFP-2008 paper on NixOS, and I believe `syscall-tracing` was used for the ASE-2014 paper on build process tracing). So from the perspective of reproducible research, creating a new policy of deleting old data is a bad idea.
