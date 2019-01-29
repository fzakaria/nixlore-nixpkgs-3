From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix for infinite recursion in VCS_INFO_detect_p4
Date: Tue, 29 Jan 2019 08:48:04 +0000
Message-ID: <54831.c458456107@nixpkgs.nixlore.dev>
In-Reply-To: <54831@nixpkgs.nixlore.dev>
References: <54831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54831#issuecomment-458456107
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, sorry didn't want it to sound like that. This problem seemed pretty non-fatal to me (because I thought it would only occur if you ran a git specific command outside of a git repo), but I think I get it now that this error happens all the time, which then sounds more reasonable to fix.
