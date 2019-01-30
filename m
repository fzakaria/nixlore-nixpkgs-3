From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 12:08:11 +0000
Message-ID: <54460.c458921230@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#issuecomment-458921230
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, GitHub shows me the list of changes including a file that has empty diff. What the… convenient and consistent UI.

I like the current version much better; I am not sure if handling repeated buildInputs in the shell code is worth the effort (maybe we could just see how it goes).

Do I understand correctly that you expect this version of interpreter packages to stick for a while?

I guess if this part is stable, I could reread it once more and merge it…
