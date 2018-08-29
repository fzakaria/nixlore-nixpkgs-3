From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crashplan is broken
Date: Wed, 29 Aug 2018 08:21:06 +0000
Message-ID: <45735.c416867879@nixpkgs.nixlore.dev>
In-Reply-To: <45735@nixpkgs.nixlore.dev>
References: <45735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45735#issuecomment-416867879
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, although in my opinion, given that there is only one version of crashplan again, crashplan for small business should be renamed to just crashplan.
`pkgs/applications/backup/crashplan/CrashPlanDesktop.patch` and `pkgs/applications/backup/crashplan/CrashPlanEngine.patch` should be removed too.
I'm trying to update crashplan for small business to the current version.
