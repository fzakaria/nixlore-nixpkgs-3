From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Sun, 11 Mar 2018 12:36:29 +0000
Message-ID: <36755.c372112182@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372112182
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd actually like to go further than this. Git is distribtued anyway, if a given branch isn't on a special list of "this branch is persistent and never force-pushed" branches (which should be a subset of "this branch is protected on github" anyway), it should just be automatically deleted after N days of inactivity.
