From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea/pycharm: Fonts not rendering properly
Date: Fri, 07 Apr 2017 09:33:49 +0000
Message-ID: <24702.c292489316@nixpkgs.nixlore.dev>
In-Reply-To: <24702@nixpkgs.nixlore.dev>
References: <24702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24702#issuecomment-292489316
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. This was a little premature. It seems this problem is more of an openSUSE problem than a nixpkgs problem.
Going to:
"Font Settings" and changing "Use anti-aliasing" from "System Settings" to "Enabled" resolved the problem.
I found the solution here: http://askubuntu.com/questions/584922/how-do-i-fix-fonts-not-rendering-and-missing-letters
