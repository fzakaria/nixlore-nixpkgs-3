From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: added documentation to nixpkgs manual
Date: Fri, 31 Mar 2017 15:01:10 +0000
Message-ID: <23112.c290736509@nixpkgs.nixlore.dev>
In-Reply-To: <23112@nixpkgs.nixlore.dev>
References: <23112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23112#issuecomment-290736509
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the fix for slock is just one line extra to a configuration.nix, I'm tempted to just let this PR rest until I have more time another day. Also, I agree with a comment in  https://github.com/NixOS/nixpkgs/issues/13286 that there should be a more general fix to this so that it is easy for people who get errormessages related to setuid to lookup and identify how to fix it.
