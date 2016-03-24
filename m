From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-sipsimple: 2.6.0 -> 3.0.0 (with all dependencies)
Date: Thu, 24 Mar 2016 00:15:29 +0000
Message-ID: <13858.c200592487@nixpkgs.nixlore.dev>
In-Reply-To: <13858@nixpkgs.nixlore.dev>
References: <13858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13858#issuecomment-200592487
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pong @FRidh: I'm wondering what I should do next: I have updated all the dependencies, the desktop icon and license are included in my latest commit. 

BTW: I've reached out to the project to ask them to make it clearer in their description that they are now dual licensing (GPLv3 without constraints, and MIT-like with the two additional custom constraints you listed). I'm still awaiting their confirmation that my reading of the LICENSE file text is indeed correct.

However, maybe (since the current Blink will no longer build for users because upstream files have disappeared) it would be good to move ahead?
