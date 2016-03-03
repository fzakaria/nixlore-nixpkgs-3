From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undmg: init at 1.0.0
Date: Thu, 03 Mar 2016 13:14:00 +0000
Message-ID: <13636.c191755135@nixpkgs.nixlore.dev>
In-Reply-To: <13636@nixpkgs.nixlore.dev>
References: <13636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13636#issuecomment-191755135
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I added an install target in the Makefile so that shouldn't be necessary. The version has been bumped to 1.0.2 (not that it's all that important). Everything else looks good. I've added some error checking and made sure it's not printing out in verbose mode. There's probably a few bugs in it still and lots of unused code from XPWN, but besides that it looks good.
