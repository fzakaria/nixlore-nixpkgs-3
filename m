From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imagemagick: 6.9.5-10 -> 6.9.6-2 for CVEs (and other fixing from the subsequent breakage.)
Date: Thu, 13 Oct 2016 19:14:21 +0000
Message-ID: <19507.c253610424@nixpkgs.nixlore.dev>
In-Reply-To: <19507@nixpkgs.nixlore.dev>
References: <19507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19507#issuecomment-253610424
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from irc

> this PR fixes imagemagick issues from my latest vulnerability roundup issue. It breaks a few packages, would you like to take a look at them? I haven't managed to fix any of them :( nix-build . --keep-going -A sage -A python35Packages.wand -A python27Packages.wand -A php56Packages.imagick34 -A php56Packages.imagick -A pythonmagick -A gimpPlugins.gap -A gimp-with-plugins

you can ignore the two wand packages as the test runner was broken already it seems
