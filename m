From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Merge kde5
Date: Sat, 24 Jan 2015 16:45:39 +0000
Message-ID: <5786.c71326303@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786#issuecomment-71326303
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've renamed the `plasma5` NixOS module to `kde5`. I agree that is the name our users will expect. I also figured out how to warn users if their configuration enables KDE 4 and KDE 5 at the same time (executable names overlap, it's not safe). I believe I have addressed all the other issues in comments. Are there any remaining objections to merging this?
