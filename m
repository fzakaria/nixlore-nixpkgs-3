From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 05:07:14 +0000
Message-ID: <14994.c214971042@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214971042
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just because something is forking, doesn't mean it's ready. And a standardized way to at least let us WaitForSomething(tm) would make things easier to maintain.

Do you have an example of units where we absolutely can only continue if the service is actually ready?
