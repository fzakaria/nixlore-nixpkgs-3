From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Fixes for Mesa and Freeglut
Date: Sat, 07 May 2016 21:37:23 +0000
Message-ID: <13014.c217670299@nixpkgs.nixlore.dev>
In-Reply-To: <13014@nixpkgs.nixlore.dev>
References: <13014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13014#issuecomment-217670299
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an improvement and it's building ok for me.  Question, though: should freeglut also have a propagatedBuildDependency on the darwin GLUT framework?
