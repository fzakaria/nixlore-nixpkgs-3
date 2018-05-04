From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 18:38:37 +0000
Message-ID: <39943.c386695780@nixpkgs.nixlore.dev>
In-Reply-To: <39943@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#issuecomment-386695780
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the user needs to put the `.htaccess` file in the `dataDir` themselves. That could be done via an option, too. However, I'm also fine with merging as is. (I won't use it myself anyway as a short test seemed to indicate that it doesn't work well/at all when put behind a Tor onion service.)

Another thing that would be nice to have is a combined test for the restic and rest-server modules. But that can be done in another PR.
