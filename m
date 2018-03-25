From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surfraw error
Date: Sun, 25 Mar 2018 15:07:15 +0000
Message-ID: <24351.c375977333@nixpkgs.nixlore.dev>
In-Reply-To: <24351@nixpkgs.nixlore.dev>
References: <24351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24351#issuecomment-375977333
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not nixpkgs problem. Surfraw searches in $XDG_CONFIG_DIRS if the variable is set and stops the search if no configuration file is found. I've submitted a patch for this in kisom/surfraw/pull/2.
