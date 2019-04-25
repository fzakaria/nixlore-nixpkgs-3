From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 18:46:55 +0000
Message-ID: <60198.c486793385@nixpkgs.nixlore.dev>
In-Reply-To: <60198@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#issuecomment-486793385
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the repos and it doesn't seem that any of them use odd versions to indicate unstable. I'm not actually sure it's so common that it should be the default policy for us.

However I noticed that some of the packages have been abandoned for quite a while and aren't used anymore - I'll probably remove them in another PR or start a discussion in an issue.
